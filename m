From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sun, 10 Jul 2022 14:53:18 +0000
Message-ID: <180798.rc917407046@nixpkgs.nixlore.dev>
In-Reply-To: <180798.patch.baed548bcf90@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.patch.baed548bcf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917407046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,50 +1,61 @@
> [...]
>    meta = {
>      description = "Navidrome Music Server and Streamer compatible with Subsonic/Airsonic";
>      homepage = "https://www.navidrome.org/";
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = licenses.gpl3Only;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> -    maintainers = with maintainers; [ aciceri ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

The contents of `lib` are already in scope due to the `with` in L3.  I'd prefer if we can go without the `with lib`, or at least not use it on the whole derivation, because as you noticed earlier `lib.version` was not what you wanted.
