From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Sat, 27 Feb 2021 14:57:45 +0000
Message-ID: <91255.rc584136091@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc525732499@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc525732499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r584136091
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  installPhase = ''
> +    chmod a+x ILSpy
> +    mkdir -p \
> +      $out/bin \
> +      $out/share/applications \
> +      $out/share/pixmaps
> +    ln -s ${icon} $out/share/pixmaps/ILSpy.ico
> +    mv * $out/bin

As with most .NET apps there's one entrypoint executable plus lots of dll files and other auxiliary files that need to be in the same directory.
