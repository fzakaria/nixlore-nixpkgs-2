From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certain nginx modules fail to build
Date: Tue, 26 Jul 2022 07:56:06 +0000
Message-ID: <182935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182935
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Certain `nginx` modules have non-standard directory structures in which the root directory of the GitHub clone does not have a `config` file. For those modules, people have done stuff like this: https://github.com/NixOS/nixpkgs/blob/d198f13de6e6bc0dbcfc4db5ebb18c41aab87446/pkgs/servers/http/nginx/modules.nix#L290

However, as of 703280d031fe62a4386a41769fe188e2704c8af2, these particular modules no longer build. Removing https://github.com/NixOS/nixpkgs/blob/d198f13de6e6bc0dbcfc4db5ebb18c41aab87446/pkgs/servers/http/nginx/generic.nix#L163

allows them to build.

### Steps To Reproduce

`sudo nixos-container create my-nginx --flake .#container` with the below `flake.nix`.
``` nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }: {
    nixosConfigurations.container = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, config, ... }: {
          boot.isContainer = true;
          services.nginx = {
            enable = true;
            additionalModules = with pkgs.nginxModules; [
              # a working, normal module without any illegal reference specifier
              limit-speed

              # # contain now-illegal reference specifiers: https://github.com/NixOS/nixpkgs/pull/173721
              # # reverting this PR allows the below stuff to build
              ipscrub
              # modsecurity
              # naxsi
              # opentracing

            ];
          };
        })
      ];
    };
  };
}
```
### Notify maintainers

@waldheinz @ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11.20220724.2f0c3be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182935
