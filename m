From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sun, 25 Sep 2022 11:48:58 +0000
Message-ID: <169447.rc979396459@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc960326581@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc960326581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r979396459
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "peazip";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-MF0MwIKV/25lm+IKRdFXSMiXSQxTKksGBj/r0td+v/o=";
> +  };
> +  sourceRoot = "source/peazip-sources";

"source" is just default value for `src.name`, but someone can override `src` with some custom `name`, in such case `sourceRoot` will be broken.
