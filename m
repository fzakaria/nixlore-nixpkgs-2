From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Fri, 26 Mar 2021 21:17:18 +0000
Message-ID: <108512.rc602590541@nixpkgs.nixlore.dev>
In-Reply-To: <108512.r622538325@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev> <108512.r622538325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r602590541
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/default.nix b/pkgs/applications/video/lossless-cut-bin/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "The swiss army knife of lossless video/audio editing";
> +    homepage = "https://mifi.no/losslesscut/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ShamrockLee ];
> +  };
> +in (
> +  if stdenvNoCC.isDarwin then passthru.dmg

```suggestion
  if stdenvNoCC.isDarwin then callPackage ./dmg.nix { inherit version }
```
and so on
