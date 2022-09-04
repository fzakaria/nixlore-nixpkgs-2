From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: fix cross compilation
Date: Sun, 04 Sep 2022 21:08:07 +0000
Message-ID: <189766.rc962369546@nixpkgs.nixlore.dev>
In-Reply-To: <189766.patch.6cca61b42291@nixpkgs.nixlore.dev>
References: <189766@nixpkgs.nixlore.dev> <189766.patch.6cca61b42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189766#discussion_r962369546
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
>      "--without-debugger"
>    ] ++ lib.optionals pythonSupport [
>      "--with-python=${python}"
> +  ] ++ lib.optionals (!pythonSupport) [
> +    "--without-python"

https://github.com/NixOS/nixpkgs/blob/bb961e670f16adf5a9ccae96b82edfd9881fd730/lib/strings.nix#L663-L672

```suggestion
    (lib.withFeatureAs pythonSupport "python" python)
```
