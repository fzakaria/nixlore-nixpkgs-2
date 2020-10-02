From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: init at 11.3.0
Date: Fri, 02 Oct 2020 13:58:28 +0000
Message-ID: <99294.rc498838871@nixpkgs.nixlore.dev>
In-Reply-To: <99294.patch.afa5fba4939d@nixpkgs.nixlore.dev>
References: <99294@nixpkgs.nixlore.dev> <99294.patch.afa5fba4939d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99294#discussion_r498838871
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";
> +    sha256 = "0d1xmq21vdpn0glwfzr00s62ic8jynmgmgxl0m1834xqf3ma0ihv";
> +    stripRoot = false;
> +  };
> +
> +  dontBuild = true;
> +
> +  buildInputs = [ jdk8 makeWrapper ];

`jdk` is not needed as it's referenced anyway thanks to what is done in installPhase.

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
