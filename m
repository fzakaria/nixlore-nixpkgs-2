From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix run ...` error: unfree license, but no option to allow unfree
Date: Fri, 15 Jan 2021 02:06:52 +0000
Message-ID: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run

    > sudo nix run nixpkgs.hplipWithPlugin -c sudo hp-setup

following the manual regarding printing (I have a HP printer): 

https://nixos.wiki/wiki/Printing

I get

```
error: Package ‘hplip-3.20.5’ in /nix/store/bxbqn6c5s3adpjawj8rqb5p157v3mcs0-nixos-20.09.2577.808b5dd5cbb/nixos/pkgs/misc/drivers/hplip/default.nix:237 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

I do have configured nixos to allow unfree packages in `/etc/nixos/configuration.nix`:

```
nixpkgs.config = {
  allowUnfree = true;
};

On NixOs 20.09.2577.808b5dd5cbb (Nightingale)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109421
