From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 15:53:47 +0000
Message-ID: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds a [seafile](https://www.seafile.com/en/home/) service.
It's partly based on previous work in #15900.

Seafile's official documentation [suggest to download pre-built binaries](https://www.seafile.com/en/home/) or use a docker-compose deployment based on a sub-optimal (hardcoded path, multiple services) [image](https://github.com/haiwen/seafile-docker/tree/master).
Neither options are thrilling, that's why I went the "build from source" route and diverged from official documentation.

One component which does not appear here, but is the entry-point when deploying the official seafile "distribution", is the seafile-controller binary.
It turns out it is [mostly a supervisor](https://github.com/haiwen/seafile-server/blob/master/controller/seafile-controller.c) for the different components (seafile-server, seahub, seafdav) and can be replaced by proper systemd units.
Since "pro" components are out of scope, there are not many moving parts: only seafile-server and seahub (the web UI).

Things I checked:
- nixos tests are passing
- seahub (the webui) is working:
  - file upload
  - avatar upload
  - encrypted library creation
  - user creation
  - creating and accessing a shared link
- synchronization using seafile-client is working fine too

Most of the tests were done with the following container definition
```nix
{ pkgs, ... }: {
  services.seafile = {
    enable = true;
    ccnetSettings.General.SERVICE_URL = "http://10.233.1.2";
    adminEmail = "test@local.com";
    initialAdminPassword = "password";
  };
  services.nginx = {
    enable = true;
    virtualHosts."10.233.1.2" = {
      locations."/".proxyPass = "http://unix:/run/seahub/gunicorn.sock";
      locations."/seafhttp" = {
        proxyPass = "http://127.0.0.1:8082";
        extraConfig = ''
          rewrite ^/seafhttp(.*)$ $1 break;
          client_max_body_size 0;
          proxy_connect_timeout  36000s;
          proxy_read_timeout  36000s;
          proxy_send_timeout  36000s;
          send_timeout  36000s;
          proxy_http_version 1.1;
        '';
      };
    };
  };
  networking.firewall = { allowedTCPPorts = [ 80 ]; };
}
```
Feedback is highly welcome!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119719
base-commit: ea05036c2fb3399286928315f05f5fd4edf99fdf
