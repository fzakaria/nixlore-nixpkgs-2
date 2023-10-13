From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 14:47:58 +0000
Message-ID: <260580.rc1358366765@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1358366765
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  pname = "tslib";
> +  version = "1.22";
> +
> +  src = fetchzip {
> +    url = "https://github.com/libts/tslib/releases/download/1.22/tslib-1.22.tar.gz";
> +    sha256 = "zA3rpE6vH0d2VSL7iDY7JbzOa+SRzsLvk9z/iBzfj1g=";
> +  };

You can use the `fetchFromGitHub` fetcher directly to download the source code as-is in the repository.

```suggestion
  src = fetchFromGitHub {
    owner = "libts";
    repo = "tslib";
    rev = version;
    hash = "sha256-fiEC8WakW1ApNSTqaGVQXmbiVd3rqSF2dpunUfw296Q=";
  };
```
