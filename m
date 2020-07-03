From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 03 Jul 2020 08:07:16 +0000
Message-ID: <92106.rc449440354@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449440354
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -5,48 +5,49 @@ with lib;
> [...]
> +            download-dir   = makeAbsolute cfg.home super.download-dir;
> +            incomplete-dir = makeAbsolute cfg.home super.incomplete-dir;
> +          };
>          default =
>            {
> -            download-dir = downloadDir;
> -            incomplete-dir = incompleteDir;
> +            download-dir = "${cfg.home}/Downloads";

I personally would have preferred it to be `downloads` - lower case, but since that was the default from before I guess it'll be better to keep it that way? Not sure what would be best here...
