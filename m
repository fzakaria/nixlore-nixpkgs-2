From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Wed, 26 Jul 2023 10:14:55 +0000
Message-ID: <245442.rc1274730334@nixpkgs.nixlore.dev>
In-Reply-To: <245442.rc1274408104@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.rc1274408104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1274730334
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

For me it sounds like a specific issue with `/usr/bin/codesign` on darwin so I would still add it to this package. But I don't even own a mac so I don't care too much tbh. And I think we can both agree that meta.longDescription is easier to find for users getting having this problem then some comment in the package definition?
