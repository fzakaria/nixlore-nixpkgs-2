From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 00:13:06 +0000
Message-ID: <161221.rc812465961@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812465961
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lgl = libGL;
> +
> +  installPhase = ''
> +    cp $src extract.run
> +    chmod +x ./extract.run
> +    ./extract.run --target $out
> +    wrapProgram $out/heaven --prefix LD_LIBRARY_PATH : $libGL/lib:$out/bin:$opl/lib --run "cd $out"
> +    mv $out/heaven $out/bin/heaven

This should be before wrapProgram.

wrapProgram does two things:
* it renames the binary to $out/.heaven-wrapped
* it creates a shell script named 'heaven' that sets the specified environment variables and then executes the .heaven-wrapped binary

It still technically works since the generated shell script uses the full nix store path for .heaven-wrapped, but .heaven-wrapped will be left at the top of $out which is kind of besides the point of having a bin/ directory in the first place.

If you move the 'heaven' binary first, and then call wrapProgram on it, everything will be in bin/. Alternatively you can keep the order like this and additionally move '.heaven-wrapped' to $out/bin/.heaven-wrapped, but moving the original binary first and wrapping it when it is in the right place is cleaner.
