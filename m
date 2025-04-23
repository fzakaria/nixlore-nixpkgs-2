From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Wed, 23 Apr 2025 08:17:30 +0000
Message-ID: <253034.rc2055507842@nixpkgs.nixlore.dev>
In-Reply-To: <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r2055507842
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  src = requireFile {
> +    name = "Dungeondraft-${finalAttrs.version}-Linux64.deb";
> +    url = "https://dungeondraft.net/";
> +    hash = "sha256-ffT2zOQWKb6W6dQGuKbfejNCl6dondo4CB6JKTReVDs=";
> +  };
> +  sourceRoot = ".";
> +  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";

```suggestion
  unpackCmd = "dpkg-deb -x $curSrc .";
```
