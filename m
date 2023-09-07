From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: Patch building on Apple Silicon
Date: Thu, 07 Sep 2023 23:01:03 +0000
Message-ID: <253626.rc1319194058@nixpkgs.nixlore.dev>
In-Reply-To: <253626.patch.bcfcff9ad15c@nixpkgs.nixlore.dev>
References: <253626@nixpkgs.nixlore.dev> <253626.patch.bcfcff9ad15c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253626#discussion_r1319194058
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
> @@ -37,13 +37,21 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      "PREFIX=${placeholder "out"}"
> +      "COMPTIME=1337"
> +      "VERSION_TAG=${version}"
> +      "USE_SYSTEM_OPENCL=1"
> +      "USE_SYSTEM_XXHASH=1"
> +      "IS_APPLE_SILICON=${isAppleSilicon}"
> +    ];

```suggestion
  makeFlags = [
    "PREFIX=${placeholder "out"}"
    "COMPTIME=1337"
    "VERSION_TAG=${version}"
    "USE_SYSTEM_OPENCL=1"
    "USE_SYSTEM_XXHASH=1"
  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin" && stdenv.hostPlatform == stdenv.buildPlatform) [
    "IS_APPLE_SILICON='1'"
  ];
```
