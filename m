From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobwars: init at 2.00
Date: Sat, 09 Jan 2021 23:51:06 +0000
Message-ID: <108884.rc554487481@nixpkgs.nixlore.dev>
In-Reply-To: <108884.rc554481674@nixpkgs.nixlore.dev>
References: <108884@nixpkgs.nixlore.dev> <108884.rc554481674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108884#discussion_r554487481
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobwars/default.nix b/pkgs/games/blobwars/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rmdir $out/games
> +    cp -r {data,gfx,sound,music} $out/share/games/blobwars/
> +    # fix world readable bit
> +    find $out/share/games/blobwars/. -type d -exec chmod 755 {} +
> +    find $out/share/games/blobwars/. -type f -exec chmod 644 {} +
> +  '';
> +
> +  meta = with stdenv.lib; {

Oops, good catch, will fix this in the force-push!
