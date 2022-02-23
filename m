From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 00:15:06 +0000
Message-ID: <161221.rc812466734@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812466734
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp $src extract.run
> +    chmod +x ./extract.run
> +    ./extract.run --target $out
> +    wrapProgram $out/heaven --prefix LD_LIBRARY_PATH : $libGL/lib:$out/bin:$opl/lib --run "cd $out"
> +    mv $out/heaven $out/bin/heaven
> +  '';
> +
> +  nativeBuildInputs = [

Both buildInputs and nativeBuildInputs should be before the installPhase, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
