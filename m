From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:16:14 +0000
Message-ID: <162063.rc815554573@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815554573
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -36,15 +33,17 @@ let
>          type = with types; nullOr str;
>          default = null;
>          description = ''
> -          The user account to use for rotation.
> +          The user account to use for rotation. This setting is deprecated, please use

If that settings is to be deprecated I would use `mkRemovedOptionModule` with a message indicating to use `su`, because a simple change in the description goes easily unnoticed.
And simplify the module and test by removing the new code to support the backward compatibility.
