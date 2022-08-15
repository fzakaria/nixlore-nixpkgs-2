From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Mon, 15 Aug 2022 00:40:22 +0000
Message-ID: <186441.rc945366234@nixpkgs.nixlore.dev>
In-Reply-To: <186441.rc945363871@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev> <186441.rc945363871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#discussion_r945366234
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ppsspp/default.nix b/pkgs/applications/emulators/ppsspp/default.nix
> @@ -3,76 +3,119 @@
> [...]
> +    })];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/share/{applications,ppsspp}
> +    '' + (if enableQt then ''
> +      install -Dm555 PPSSPPQt $out/bin/ppsspp
> +      wrapProgram $out/bin/ppsspp \

In case `enableVulkan` is overridden to be `true`, it would be wrapped with `--prefix LD_LIBRARY_PATH : ${vulkanPath}`. This should allow the Qt front end to detect Vulkan, though not able to use it for now.
