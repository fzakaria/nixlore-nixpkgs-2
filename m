From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Wed, 26 Jul 2023 11:14:27 +0000
Message-ID: <245442.rc1274805556@nixpkgs.nixlore.dev>
In-Reply-To: <245442.rc1274408104@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.rc1274408104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1274805556
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -7,38 +7,49 @@
> [...]
> +, testers
>  , withGuiSupport ? true
>  , withLibsecretSupport ? true
>  , withGpgSupport ? true
>  }:
>  
> +# note: requires sandbox to be disabled on MacOS, so that
> +# .NET can find `/usr/bin/codesign` to sign the compiled binary

I'm in favor of adding it here so we can avoid user frustration, because it doesn't really hurt if we have it and in case it's not that probably not that unlikely that this is the  first time $user needs codesign.
