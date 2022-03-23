From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: unbreak build for 1.65 and 1.66
Date: Wed, 23 Mar 2022 01:55:01 +0000
Message-ID: <163216.rc832770057@nixpkgs.nixlore.dev>
In-Reply-To: <163216.patch.45adfd577c2f@nixpkgs.nixlore.dev>
References: <163216@nixpkgs.nixlore.dev> <163216.patch.45adfd577c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163216#discussion_r832770057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -126,6 +126,13 @@ stdenv.mkDerivation {
> [...]
>    })
> +  # Fix compiler warning with GCC >= 8; TODO: patch may apply to older versions
> +  ++ optional (versionAtLeast version "1.65" && versionOlder version "1.67")
> +    (fetchpatch {
> +    url = "https://github.com/boostorg/mpl/commit/f48fd09d021db9a28bd7b8452c175897e1af4485.patch";
> +    sha256 = "15d2a636hhsb1xdyp44x25dyqfcaws997vnp9kl1mhzvxjzz7hb0";
> +    stripLen = 1;
> +  })

```suggestion
      url = "https://github.com/boostorg/mpl/commit/f48fd09d021db9a28bd7b8452c175897e1af4485.patch";
      sha256 = "15d2a636hhsb1xdyp44x25dyqfcaws997vnp9kl1mhzvxjzz7hb0";
      stripLen = 1;
    })
```
