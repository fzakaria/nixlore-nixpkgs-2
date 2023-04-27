From: "BKSalman" <BKSalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytdlp-gui: init at 0.2.5
Date: Thu, 27 Apr 2023 11:00:09 +0000
Message-ID: <224140.rc1178986279@nixpkgs.nixlore.dev>
In-Reply-To: <224140.rc1176892087@nixpkgs.nixlore.dev>
References: <224140@nixpkgs.nixlore.dev> <224140.rc1176892087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224140#discussion_r1178986279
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

> Please take a look at the repo for examples

I've looked at [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/backup/ludusavi/default.nix) (it uses "Iced" the same GUI library I'm using, but it's using a different renderer), but it doesn't work, even after adding `vulkan-loader`, and  `vulkan-headers`, probably because `Vulkan` isn't being loaded or something like that, do you have a solution for that?

also, could you please explain the benefit of using `patchelf` over `wrapProgram`?
