From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 09:35:40 +0000
Message-ID: <126145.rc647282699@nixpkgs.nixlore.dev>
In-Reply-To: <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647282699
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [ docbook5 x11 libGL libGLU docbook2x autoreconfHook pkg-config wxGTK30-gtk3 ffmpeg proj python (perl532.withPackages (perlPackages: with perlPackages; [ LocalePO ] )) ];
> +
> +  src = builtins.fetchGit {
> +    url = "git://git.survex.com/survex";
> +    rev = "38bc41554efda8c15494ca44e5fc17c8146a077f";
> +    ref = "refs/tags/${version}";
> +  };

> while evaluating the attribute 'src' of the derivation 'survex-1.2.44' at <…>/pkgs/stdenv/generic/make-derivation.nix:201:11:
> access to URI 'git://git.survex.com/survex' is forbidden in restricted mode
```suggestion
  src = fetchgit {
    url = "git://git.survex.com/survex";
    rev = version;
    sha256 = "11gaqmabrf3av665jy3mr0m8hg76fmvnd0g3rghzmyh8d8v6xk34";
  };
```
There's a GitHub repo for this project ([ojwb/survex](https://github.com/ojwb/survex)), do you know if this is official? They have already tagged a version 1.2.45 there.
