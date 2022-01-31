From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 18:51:07 +0000
Message-ID: <157555.rc795968098@nixpkgs.nixlore.dev>
In-Reply-To: <157555.rc795956915@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev> <157555.rc795956915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r795968098
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix b/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  postInstall = ''
> +    glib-compile-schemas "$out/share/glib-2.0/schemas"
> +  '';
> +
> +  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";
> +
> +  doCheck = false;

I added nautilus as `checkBuildInputs` and now it can verify the nautilus-version.
