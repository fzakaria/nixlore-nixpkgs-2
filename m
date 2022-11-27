From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sun, 27 Nov 2022 12:57:49 +0000
Message-ID: <201997.rc1032927272@nixpkgs.nixlore.dev>
In-Reply-To: <201997.patch.b1f2bfa15fb4@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev> <201997.patch.b1f2bfa15fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#discussion_r1032927272
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -369,13 +374,14 @@ let
> [...]
>        sha256 = if cudaSupport then
> -        "sha256-KtVReqHL3zxE8TPrqIerSOt59Mgke/ftoFZKMzgX/u8="
> +        "sha256-SudzMTxfifKJJso6haCgOD2dXeAhYSXHA2nzq1ErTHg="
> +      else if stdenv.isDarwin && stdenv.isAarch64 then
> +        # FIXME: this checksum is currently wrong, since the tensorflow dependency fetch is broken on darwin
> +        "sha256-u+ODHAZDlGe06PUWId4sNKyl60vhAPMd01jMm2EvN8E="
> +      else if stdenv.isDarwin && stdenv.isx86_64 then
> +        "sha256-j2k9Q+k41444nP1VjjkkNjXRov1uAda4RCMDMAthjr0="

```suggestion
        "sha256-/qPUDgfKsWCZh/pgZM4wm9+4U9U5kxxv7q3Uh7zKSO4="
```
