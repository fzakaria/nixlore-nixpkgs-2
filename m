From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 13:27:27 +0000
Message-ID: <224144.rc1155111487@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1155107209@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1155107209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155111487
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt  \
> +       --replace "numpy>=1.16.0,<1.24" "numpy"  \
> +       --replace "matplotlib>=3.2, <3.7" "matplotlib"  \
> +       --replace "scipy>=1.4.1, <1.10" "scipy"
> +  '';

I have used this hook before, but for some reason neither `pythonRelaxDeps = [ ... ]` nor `pythonRelaxDeps = true` worked.  I've seen this happen when reviewing also so perhaps it's a bug.
