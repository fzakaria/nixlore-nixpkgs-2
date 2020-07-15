From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filtron: init at 0.2.0
Date: Wed, 15 Jul 2020 14:39:07 +0000
Message-ID: <93181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93181
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I packaged `filtron` in order to protect a `searx` instance from bots and unwanted traffic.
I packaged its go dependencies as well.

The code I use to run filtron as a service:
```
  # Startup a filtron server.
  systemd.services.filtron-main = {
      wantedBy = [ "multi-user.target" ]; 
      after = [ "network.target" ];
      description = "Start a filtron instance.";
      serviceConfig = {
        User = "filtronm";
        ExecStart = ''
          ${pkgs.filtron}/bin/filtron -rules /etc/nixos/filtron-rules.json -target "127.0.0.1:8100"
        '';
      };
   };
```
My searx instance running as a service on port 8100 (I use a systemd service because I have two searx instances on the server)
```
  # Startup a main searx server.
  systemd.services.searx-main = {
      wantedBy = [ "multi-user.target" ]; 
      after = [ "network.target" ];
      description = "Start a main searx instance.";
      serviceConfig = {
        User = "searxm";
        ExecStart = ''
          ${pkgs.searx}/bin/searx-run
        '';
        Environment = [
          "SEARX_SETTINGS_PATH=/etc/nixos/searx-config.yml"
        ];         
      };
   };
```
Apache configuration:
```
  services.httpd.virtualHosts."searx.example".extraConfig = ''
    # Disable logs for privacy.
    SetEnvIf Request_URI "/" dontlog
    # Proxy addresses.
    ProxyPass / http://127.0.0.1:4004/
    ProxyPassReverse / http://127.0.0.1:4004/
  '';
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93181
base-commit: b4692e4197869c42c46d77e31af7e687e1892f55
