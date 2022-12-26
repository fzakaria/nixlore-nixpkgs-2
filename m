From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:33:24 +0000
Message-ID: <207770.rc1057305442@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057305442
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +  hardeningDisable = [ "all" ];
> +
> +  # Many warnings are being treated as errors
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-error"
> +  ];
> +
> +  nativeBuildInputs = [ python3 llvmPackages.bintools copyDesktopItems makeWrapper cmake ninja pkg-config lsb-release clang imagemagick ];

I would really prefer for this to be split with newlines, that makes reading future diffs much nicer. Something like this:
```nix
nativeBuildInputs = [
  python3
  llvmPackages.bintools
  ...
];
```
Same goes for `buildInputs`.
