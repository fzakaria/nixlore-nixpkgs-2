From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joshuto: init at 0.9.0
Date: Sat, 11 Sep 2021 18:18:16 +0000
Message-ID: <137201.rc706644919@nixpkgs.nixlore.dev>
In-Reply-To: <137201.patch.ebc030ce758b@nixpkgs.nixlore.dev>
References: <137201@nixpkgs.nixlore.dev> <137201.patch.ebc030ce758b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137201#discussion_r706644919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/joshuto/default.nix b/pkgs/applications/misc/joshuto/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "08d6h7xwcgycw5bdzwwc6aaikcrw3yc7inkiydgml9q261kql7zl";
> +    # upstream includes an outdated Cargo.lock that stops cargo from compiling
> +    postFetch = ''
> +      mkdir -p $out
> +      tar xf $downloadedFile --strip=1 -C $out
> +      substituteInPlace $out/Cargo.lock \
> +        --replace 0.8.6 0.9.0

```suggestion
        --replace 0.8.6 ${version}
```
