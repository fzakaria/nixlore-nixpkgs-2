From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rime: support custom data dir from environment variable for nixos and nix specially
Date: Fri, 22 Apr 2022 00:29:06 +0000
Message-ID: <167032.rc855682606@nixpkgs.nixlore.dev>
In-Reply-To: <167032.rc855379114@nixpkgs.nixlore.dev>
References: <167032@nixpkgs.nixlore.dev> <167032.rc855379114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167032#discussion_r855682606
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime-with-nix-env-variable.patch b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime-with-nix-env-variable.patch
> @@ -0,0 +1,18 @@
> [...]
> ++++ b/src/rimeengine.cpp
> +@@ -164,7 +164,10 @@ void RimeEngine::rimeStart(bool fullcheck) {
> +             RIME_ERROR() << "Failed to create user directory: " << userDir;
> +         }
> +     }
> +-    const char *sharedDataDir = RIME_DATA_DIR;
> ++    const char *sharedDataDir = getenv("NIX_RIME_DATA_DIR");
> ++    if (!sharedDataDir) {

The librime only supports for one dictory during built time. This patch is make that dictory working in runtime for fcitx5-rime. If we want suuport for multiple directories, we have to patch librime instead of this and the work may be huge.
