From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: init at 6.8.1
Date: Wed, 25 Nov 2020 00:37:46 +0000
Message-ID: <96673.rc530033777@nixpkgs.nixlore.dev>
In-Reply-To: <96673.patch.c012b79c0435@nixpkgs.nixlore.dev>
References: <96673@nixpkgs.nixlore.dev> <96673.patch.c012b79c0435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96673#discussion_r530033777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mympd/default.nix b/pkgs/applications/audio/mympd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://jcorporation.github.io/myMPD/";
> +    description = "A standalone and mobile friendly web mpd client with a tiny footprint and advanced features";
> +    maintainers = [ stdenv.lib.maintainers.doronbehar ];
> +    platforms = stdenv.lib.platforms.unix;
> +    license = stdenv.lib.licenses.gpl2Plus;
> +  };

```suggestion
  meta = with stdenv.lib; {
    homepage = "https://jcorporation.github.io/myMPD/";
    description = "A standalone and mobile friendly web mpd client with a tiny footprint and advanced features";
    maintainers = with maintainers; [ doronbehar ];
    platforms = platforms.unix;
    license = licenses.gpl2Plus;
  };
```
