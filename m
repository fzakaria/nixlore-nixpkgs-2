From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch-ui: Add wayland support
Date: Mon, 28 Aug 2023 23:08:23 +0000
Message-ID: <242271.rc1308040401@nixpkgs.nixlore.dev>
In-Reply-To: <242271.patch.9fc5a391e443@nixpkgs.nixlore.dev>
References: <242271@nixpkgs.nixlore.dev> <242271.patch.9fc5a391e443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242271#discussion_r1308040401
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -33,6 +34,7 @@ python3Packages.buildPythonApplication rec {
>      pyinotify
>      notify2
>      pyasn
> +    qtwayland

Please add it to `buildInputs`, `wrapQtAppsHook` will pick it up from there so it's unnecessary to propagatedBuildInputs it.
