From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 12:47:22 +0000
Message-ID: <261006.rc1359372758@nixpkgs.nixlore.dev>
In-Reply-To: <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359372758
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Vencord";
> +    repo = "Vesktop";
> +    rev = "v${version}";
> +    sha256 = "sha256-Njs3tACxUyRolYUtS/q2lITIQnUBFXVXWZEfQ66HpPM=";
> +  };

```suggestion
buildNpmPackage (finalAttrs: {
  pname = "vesktop";
  version = "0.3.3";

  src = fetchFromGitHub {
    owner = "Vencord";
    repo = "Vesktop";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-Njs3tACxUyRolYUtS/q2lITIQnUBFXVXWZEfQ66HpPM=";
  };
```
