From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 22:23:32 +0000
Message-ID: <210917.c1399344184@nixpkgs.nixlore.dev>
In-Reply-To: <210917@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#issuecomment-1399344184
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll have to add `documentation.nixos.includeAllModules = true;` to include your new module in the build. with that set the file changes:
```
nix-repl> sys = (nixos ({ lib, ... }: { options.extra-opt = lib.mkOption { description = "<para>the extra option</para>"; }; config = { fileSystems."/".device = "x"; boot.loader.grub.enable = false; documentation.nixos.includeAllModules = true; }; }))
nix-repl> :b sys._module.args.pkgs.writeScript "check" sys.config.system.activationScripts.check-manual-docbook 
  out -> /nix/store/dcwi0xrqll1h2p0b8xn9fbv0xsgmi7pp-check
```
```
~/git/nixpkgs on  deprecate-docbook-options 
❯  cat /nix/store/dcwi0xrqll1h2p0b8xn9fbv0xsgmi7pp-check 
if [[ $(cat /nix/store/1gd5v5p200khl09yvhfb2v8rb1k24wc9-options-used-docbook) = 1 ]]; then
  echo -e "\e[31mwarning\e[0m: This configuration contains option documentation in docbook." \
          "Support for docbook is deprecated and will be removed after NixOS 23.05." \
          "See nix-store --read-log /nix/store/26jsp9462a8np8vrhi829c15sj91rf27-options.json.drv"
fi

~/git/nixpkgs on  deprecate-docbook-options 
❯  cat /nix/store/1gd5v5p200khl09yvhfb2v8rb1k24wc9-options-used-docbook
1
```
