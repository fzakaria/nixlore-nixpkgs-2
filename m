From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Tue, 04 May 2021 09:22:57 +0000
Message-ID: <116800.rc625633463@nixpkgs.nixlore.dev>
In-Reply-To: <116800.rc597518198@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev> <116800.rc597518198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800#discussion_r625633463
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      Originally made for Ludum Dare 47 "Stuck In a Loop".
> +    '';
> +    homepage = "https://ninja-muffin24.itch.io/funkin";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = with platforms; windows ++ darwin ++ linux;
> +    broken = stdenv.system != "x86_64-linux";

I've re-added the original `broken` line because this should be buildable from source on more than just x86_64-linux, but everything else either has binary format or linking problems because of pre-compiled executables and libraries in some Haxelib packages. I've added a comment explaining the situation.
