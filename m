From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Thu, 28 Jan 2021 01:53:51 +0000
Message-ID: <107478.rc565766579@nixpkgs.nixlore.dev>
In-Reply-To: <107478.rc548911677@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.rc548911677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r565766579
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib $out/share
> +    cp -R usr/* $out/
> +    rm $out/lib/insync/libGLX.so.0
> +    rm $out/lib/insync/libQt5*
> +    sed -i 's|/usr/lib/insync|/lib/insync|' "$out/bin/insync"
> +    wrapQtApp "$out/lib/insync/insync"

That's just how they build it upstream; I think it assumes that CWD is in that directory at launch, and there is a separate wrapper script in $out/bin that actually launches the app.
