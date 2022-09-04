From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Sun, 04 Sep 2022 11:29:51 +0000
Message-ID: <188322.rc962297408@nixpkgs.nixlore.dev>
In-Reply-To: <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r962297408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,39 +1,127 @@
> [...]
> -    mkdir -p $out/share/man/man1/
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/{man/man1,icons/hicolor/scalable/apps}}
> +
>      cp ./bin/yabai $out/bin/yabai
> +    ln -s ${loadScriptingAddition} $out/bin/yabai-load-sa
>      cp ./doc/yabai.1 $out/share/man/man1/yabai.1

We should use installManPage instead.
