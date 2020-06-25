From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martin: init at 0.5.0
Date: Thu, 25 Jun 2020 17:39:56 +0000
Message-ID: <89629.rc445727854@nixpkgs.nixlore.dev>
In-Reply-To: <89629.patch.d1ba7a4b2735@nixpkgs.nixlore.dev>
References: <89629@nixpkgs.nixlore.dev> <89629.patch.d1ba7a4b2735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89629#discussion_r445727854
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/martin/default.nix b/pkgs/servers/martin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1i9zhmjkgid4s90n52wqmrl3lwswcaxd6d47ssycgjl1nv0jla4k";
> +  };
> +
> +  cargoSha256 = "08rr783qvpm1q7s60k7mh3k5npf0lg5s1x74lnxcxdgrlgpn5gcf";
> +  verifyCargoDeps = true;
> +
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;

```suggestion
  buildInputs = with stdenv; lib.optional isDarwin Security;
```
