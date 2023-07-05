From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Wed, 05 Jul 2023 19:08:15 +0000
Message-ID: <229281.rc1253519674@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1199170502@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1199170502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1253519674
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr-bin/default.nix b/pkgs/applications/graphics/vpuppr-bin/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    cp vpuppr.pck $out/share/vpuppr/
> +    install -Dm555 vpuppr.x86_64 $out/share/vpuppr/vpuppr.x86_64
> +
> +    mkdir -p $out/bin
> +    ln -s $out/share/vpuppr/vpuppr.x86_64 $out/bin/vpuppr
> +
> +    wrapProgram $out/bin/vpuppr \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"

I tried as per the posts above - but my nix knowledge appears to not be good enough to try and solve why it's failing... any thoughts?
