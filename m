From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Thu, 28 May 2020 11:01:20 +0000
Message-ID: <89084.rc431753052@nixpkgs.nixlore.dev>
In-Reply-To: <89084.rc431676809@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.rc431676809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431753052
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    done;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Handsewn bespoke linuxvst plugins";
> +    homepage = http://www.airwindows.com/airwindows-linux/;
> +    # airwindows is mit, but the vst sdk is unfree
> +    license = licenses.unfree;

https://github.com/NixOS/nixpkgs/pull/45430#issuecomment-415680981

> The best solution would be to make the vst sdk a separate unfree package and make airwave and airwindows reference it as a dependency. That would correctly describe the licensing situation.

is essentially what I'm suggesting. Adding `unfree` to just the internally used sdk derivation and setting this to `mit` accurately describes the licensing afaict, and I believe it will still act like an `unfree` package overall due to depending on one.

Since your linked PR, https://github.com/NixOS/nixpkgs/commit/dfc27a84302db6a2d798b99a8e35dedf2690a82b did just that: the sdk was marked as `unfree` and the main derivation itself continues being `mit`.

So I think it should be fine?
