From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 12:23:44 +0000
Message-ID: <142850.rc736479513@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602931@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736479513
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/Virtuslab/scala-cli/releases/download/v${version}/${asset.asset}";
> +        sha256 = asset.sha256;
> +      };
> +
> +  unpackPhase = ''
> +    cat $src | gzip -d > scala-cli
> +  '';

For now keep this way. Maybe the unpack hook is confused by the file format.

Just a small correction:
```suggestion
  unpackPhase = ''
    gzip -d < $src > scala-cli
  '';
```
