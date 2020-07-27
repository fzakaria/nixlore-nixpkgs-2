From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 27 Jul 2020 04:09:41 +0000
Message-ID: <92106.rc460636654@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc460501324@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc460501324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r460636654
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -1,52 +1,56 @@
> [...]
> +        # TODO: switch to types.config.json as prescribed by RFC0042 once it's implemented
>          type = types.attrs;
> +        apply = attrs:
> +          let super = recursiveUpdate default attrs; in
> +          super // {
> +            download-dir   = makeAbsolute cfg.home super.download-dir;
> +            incomplete-dir = makeAbsolute cfg.home super.incomplete-dir;
> +          };

They were here to ensure those paths are absolute because they must be used as such in `BindPaths=`. I've simplified the code by using assertions to `types.path.check` them.
