From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Tue, 04 Apr 2023 13:28:54 +0000
Message-ID: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Adding advanced log configuration

Example:
```
...
  services.nginx.accessLogs = [
    { file = "/var/log/nginx/all_access.log"; gzip = 5; flush = "3m"; }
  ];
  services.nginx.errorLogs = [
    { file = "/var/log/nginx/all_error.log"; logLevel = "notice"; }
  ];
...
  services.nginx.virtualHosts."example.com" = {
..
    accessLogs = [
      { file = "/var/log/nginx/example.com_access.log"; }
      { file = "/path/to/access.log";  gzip = 9; flush = "5m"; }
    ];
    errorLogs = [
      { file = "/var/log/nginx/example.com_error.log"; logLevel = "info"; }
      { stderr = true; }
    ];
..
      locations."/example/" = {
...
        accessLogs = [
          { file = "/var/log/nginx/locationa_access.log"; buffer = "512k";  gzip = 1; flush = "10m"; }
        ];
        errorLogs = [
          { file = "/var/log/nginx/locations_error.log"; logLevel = "warn"; }
        ];
...
      };
...
  };
...

```

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224654
base-commit: 02c3ec8b381c6ddf9c559c50bf6ae5964521f9e0
