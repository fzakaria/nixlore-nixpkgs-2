From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobwars: init at 2.00
Date: Sun, 10 Jan 2021 00:17:52 +0000
Message-ID: <108884.rc554489576@nixpkgs.nixlore.dev>
In-Reply-To: <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
References: <108884@nixpkgs.nixlore.dev> <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108884#discussion_r554489576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobwars/default.nix b/pkgs/games/blobwars/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  makeFlags = [ "PREFIX=$(out)" "RELEASE=1" ];
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    install -Dm755 $out/games/blobwars -t $out/bin
> +    rm $out/games/blobwars
> +    rmdir $out/games

```suggestion
    rm -r $out/games/
```
