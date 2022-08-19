From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Fri, 19 Aug 2022 20:00:32 +0000
Message-ID: <181821.rc950522771@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc943732532@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc943732532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r950522771
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,33 +1,41 @@
> [...]
>  
>    cmakeFlags = [ "-DCTESTS=ON" ];
>    doCheck = true;
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  preConfigure = ''
> +    patchShebangs ci/isdir.py src/protocol/gen-pb.py

It is needed:

https://github.com/Snaipe/Criterion/blob/56f8f1a4d06eb144d1b7c6a26619ab6adff9fdc8/meson.build#L22

When I said no harm done, I meant that there is no need to patch `meson.build` to not run that file. I understand the concern that some file from a `ci` directory may run some CI-only related stuff, but not in this case.

(And the shebang needs to be patched).
