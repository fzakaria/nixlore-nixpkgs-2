From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobwars: init at 2.00
Date: Mon, 15 Feb 2021 00:19:00 +0000
Message-ID: <108884.rc575889063@nixpkgs.nixlore.dev>
In-Reply-To: <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
References: <108884@nixpkgs.nixlore.dev> <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108884#discussion_r575889063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobwars/default.nix b/pkgs/games/blobwars/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rm -r $out/games
> +    cp -r {data,gfx,sound,music} $out/share/games/blobwars/
> +    # fix world readable bit
> +    find $out/share/games/blobwars/. -type d -exec chmod 755 {} +
> +    find $out/share/games/blobwars/. -type f -exec chmod 644 {} +
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
