From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:26:55 +0000
Message-ID: <221862.rc1141048219@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141048219
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    Comment=A Community-led Hyper-Hackable Text Editor
> +    Exec=$out/bin/${name}
> +    Icon=$out/opt/Pulsar/resources/pulsar.png
> +    Terminal=false
> +    Type=Application
> +    Categories=Development;TextEditor;
> +    MimeType=text/plain;
> +    EOF

Check out `makeDesktopItem` and `copyDesktopItems` to instead do this via Nix and automatically validate & install the resulting desktop file.

https://github.com/NixOS/nixpkgs/blob/ac718d02867a84b42522a0ece52d841188208f2c/pkgs/games/katawa-shoujo/default.nix#L81-L88
