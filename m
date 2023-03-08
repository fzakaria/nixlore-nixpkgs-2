From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Wed, 08 Mar 2023 20:26:14 +0000
Message-ID: <219954.rc1129987407@nixpkgs.nixlore.dev>
In-Reply-To: <219954.patch.0645548e9d0c@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev> <219954.patch.0645548e9d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954#discussion_r1129987407
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -1,37 +1,84 @@
> [...]
> +    x86_64-linux = "osu.AppImage";
> +  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
> +
> +  fileHash = {
> +    aarch64-darwin = "sha256-vfDEEU+InD5uIc1QKceM2SN1GlWV93DySn3ik1MSYf4=";
> +    x86_64-darwin = "sha256-dK+qqwBzuPXHqQk8U3TpWQBWEz+8S9GHShVwTTq2BBQ=";
> +    x86_64-linux = "sha256-W3XJ7HtJM5iFI8OOTTu8IBHMerZSCETHMemkoTislK8=";
> +  }.${stdenv.system};

More of a personal preference, but I would have both information in the same attrset. Something like:

```suggestion
  file = {
    aarch64-darwin = {
      name = "osu.app.Apple.Silicon.zip";
      hash = "sha256-vfDEEU+InD5uIc1QKceM2SN1GlWV93DySn3ik1MSYf4=";
    };
    x86_64-darwin = {
      name = "osu.app.Intel.zip";
      hash = "sha256-dK+qqwBzuPXHqQk8U3TpWQBWEz+8S9GHShVwTTq2BBQ=";
    };
    x86_64-linux = {
      name = "osu.AppImage";
      hash = "sha256-W3XJ7HtJM5iFI8OOTTu8IBHMerZSCETHMemkoTislK8=";
    };
  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
```
