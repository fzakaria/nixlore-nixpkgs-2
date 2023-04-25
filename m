From: "BKSalman" <BKSalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytdlp-gui: init at 0.2.5
Date: Tue, 25 Apr 2023 20:12:56 +0000
Message-ID: <224140.rc1176991585@nixpkgs.nixlore.dev>
In-Reply-To: <224140.rc1176892087@nixpkgs.nixlore.dev>
References: <224140@nixpkgs.nixlore.dev> <224140.rc1176892087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224140#discussion_r1176991585
X-GitHub-Login: BKSalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ytdlp-gui/default.nix b/pkgs/applications/misc/ytdlp-gui/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    done
> +    install -Dm644 "$src/data/applications/ytdlp-gui.desktop" -t "$out/share/applications/"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/ytdlp-gui \
> +      --prefix PATH : ${lib.makeBinPath [ pkgs.gnome.zenity pkgs.libsForQt5.kdialog]}\
> +      --suffix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath buildInputs}

> Can we use patchelf instead?

how would the syntax be? haven't used it before :thinking:
