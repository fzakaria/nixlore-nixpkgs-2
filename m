From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnpdf: init at 4.0.4
Date: Sun, 15 May 2022 16:32:20 +0000
Message-ID: <173156.rc873193559@nixpkgs.nixlore.dev>
In-Reply-To: <173156.rc873191942@nixpkgs.nixlore.dev>
References: <173156@nixpkgs.nixlore.dev> <173156.rc873191942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173156#discussion_r873193559
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validphys2/default.nix b/pkgs/development/python-modules/validphys2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "validphys2";
> +  version = "4.0";
> +  format = "setuptools";
> +
> +  inherit (nnpdf) src;
> +
> +  prePatch = ''
> +    cd validphys2

`sourceRoot` is broken by design. Your variant will break when overriding with a local path like `src = lib.cleanSources ./nnpdf` and possibly also for overriding to `fetchurl` and `fetchgit`.
