From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 16:00:03 +0000
Message-ID: <101071.rc584149011@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583130735@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583130735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584149011
X-GitHub-Login: ju1m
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

I've rewritten using `''` and `+`. Concerning the rightness, this is allowing PAM to load the PAM modules enabled in the Nix configuration.
