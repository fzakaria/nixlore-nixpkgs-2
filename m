From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:07:14 +0000
Message-ID: <101071.rc583130735@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583130735
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -895,6 +895,61 @@ in
>          runuser-l = { rootOK = true; unixAuth = false; };
>        };
>  
> +    security.apparmor.includes."abstractions/pam" = let
> +      isEnabled = test: fold or false (map test (attrValues config.security.pam.services));
> +      in ''
> +      ${lib.concatMapStringsSep "\n"

We have to do something about readability again. I only see ${}${{}$} here and can't really figure out what might be right.
