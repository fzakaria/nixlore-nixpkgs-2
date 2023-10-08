From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] confluent-cli: update 3.17.0 -> 3.37.0, add aarch64 darwin and linux
Date: Sun, 08 Oct 2023 04:03:19 +0000
Message-ID: <259683.rc1349618683@nixpkgs.nixlore.dev>
In-Reply-To: <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
References: <259683@nixpkgs.nixlore.dev> <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259683#discussion_r1349618683
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/confluent-cli/default.nix b/pkgs/development/tools/confluent-cli/default.nix
> @@ -2,17 +2,29 @@
> [...]
>    # To get the latest version:
>    # curl -L https://cnfl.io/cli | sh -s -- -l | grep -v latest | sort -V | tail -n1
> -  src = fetchurl (if stdenv.hostPlatform.isDarwin then {
> +  src = fetchurl (
> +    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then {
>        url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${version}/confluent_${version}_darwin_amd64.tar.gz";
> -      sha256 = "03104736f65591a5be9536424460d9b8c8fc8ac8b5eb646e832371397aaf7cef";
> +      sha256 = "ea2e59de6d203333eea969bf4893aec633b78a887f52193703dbb2924b187cfa";

```suggestion
      hash = "ea2e59de6d203333eea969bf4893aec633b78a887f52193703dbb2924b187cfa";
```
