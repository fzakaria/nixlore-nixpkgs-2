From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Tue, 26 Sep 2023 23:46:19 +0000
Message-ID: <256407.rc1337882674@nixpkgs.nixlore.dev>
In-Reply-To: <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1337882674
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -45,14 +106,22 @@ in {
>            `programs.rust-motd` is incompatible with `users.motd`!
>          '';
>        }
> +      { assertion = length cfg.order == length (attrNames cfg.settings)
> +          && all (section: cfg.settings?${section}) cfg.order;

```suggestion
      { assertion = sort (a: b: a < b) cfg.order == attrNames cfg.settings;
```
