From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Sun, 13 Dec 2026 02:09:53 +0000
Message-ID: <601343.rc4901796305@nixpkgs.nixlore.dev>
In-Reply-To: <601343.patch.158bc6640f0e@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.patch.158bc6640f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4901796305
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    substituteInPlace $out/lib/systemd/user/nmrs-tray.service \
> +      --replace-fail /usr/bin/nmrs-gui $out/bin/nmrs-gui
> +  '';
> +
> +  # These are dlopen()ed at runtime
> +  postFixup = ''
> +    patchelf $out/bin/nmrs-gui \
> +      --add-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} \

does patchelf check for duped rpaths? Otherwise you’d be adding the build inputs twice I think.
