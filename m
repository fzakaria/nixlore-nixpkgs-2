From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Tue, 13 Apr 2021 22:00:40 +0000
Message-ID: <119367.rc612804318@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r612804318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    cp spotify-adblock.so $out/lib/
> +
> +    # wrapper
> +    str=""
> +    str+="#!${pkgs.runtimeShell}\n"
> +    str+="LD_PRELOAD=$out/lib/spotify-adblock.so exec ${pkgs.spotify}/bin/spotify\n"
> +    echo "$str" >$out/bin/spotify-adblock

```suggestion
    echo "#!${pkgs.runtimeShell}
    LD_PRELOAD=$out/lib/spotify-adblock.so exec ${pkgs.spotify}/bin/spotify
    " >$out/bin/spotify-adblock
```
