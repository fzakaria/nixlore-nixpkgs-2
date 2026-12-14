From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Mon, 14 Dec 2026 03:14:46 +0000
Message-ID: <601343.rc4907942877@nixpkgs.nixlore.dev>
In-Reply-To: <601343.rc4901804239@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.rc4901804239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4907942877
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    install -Dm644 nmrs.desktop -t $out/share/applications
> +    install -Dm644 assets/nmrs.svg -t $out/share/icons/hicolor/scalable/apps
> +    install -Dm644 nmrs-tray.service -t $out/lib/systemd/user
> +    substituteInPlace $out/lib/systemd/user/nmrs-tray.service \
> +      --replace-fail /usr/bin/nmrs-gui $out/bin/nmrs-gui
> +  '';
> +
> +  # These are dlopen()ed at runtime

I see I did not know that. That’s good to know though. 

As it is right now aren’t you adding a bunch rpaths that are unused? Can you add the shrink patchelf command after too
