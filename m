From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Mon, 26 Jul 2021 13:01:41 +0000
Message-ID: <130105.rc676581915@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc673241053@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc673241053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r676581915
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      name = pname;
> +      exec = binaryName;
> +      icon = pname;
> +      desktopName = "Aether";
> +      genericName = meta.description;
> +      categories = "Network;";
> +      mimeType = "x-scheme-handler/aether";
> +    };

Thanks for the explanation.

In contrast to the example, I had to add `runHook postInstall` to the `installPhase` block, otherwise `copyDesktopItems` would just not execute.

Again I have no idea why that is...
