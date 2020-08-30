From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sun, 30 Aug 2020 13:32:55 +0000
Message-ID: <96388.rc479770598@nixpkgs.nixlore.dev>
In-Reply-To: <96388.rc478155152@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.rc478155152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r479770598
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/somafm-cli/default.nix b/pkgs/tools/misc/somafm-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    wrapProgram $out/bin/somafm --prefix PATH ":" ${curl}/bin:${jq}/bin:${mpv}/bin ;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Listen to SomaFM in your terminal via pure bash";
> +    homepage = "https://github.com/rockymadden/somafm-cli";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I think it's probably either way, but some builders set it to a specific value if you leave it out, e.g. `buildRustPackage` and `buildGoModule` set it to the platforms supported by the Rust and Go compilers respectively. I guess that's the motivation to leave it out.
