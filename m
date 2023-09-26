From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 21:25:13 +0000
Message-ID: <250805.rc1337800427@nixpkgs.nixlore.dev>
In-Reply-To: <250805.rc1337631449@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.rc1337631449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337800427
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -1,52 +1,108 @@
> [...]
> +
> +### texlive.combine backward compatibility
> +, __extraName ? "combined"
> +, __extraVersion ? ""
> +# emulate the old texlive.combine (e.g. add man pages to main output)
> +, __combine ? false
> +# adjust behavior further if called from the texlive.combine wrapper
> +, __fromCombineWrapper ? false

I expect these arguments to disappear once `texlive.combine` is phased out completely, and they are only used internally to mimic the old behaviours. Re `__extraName`, I wouldn't commit on a particular interface, and after all I don't think it's really needed.
