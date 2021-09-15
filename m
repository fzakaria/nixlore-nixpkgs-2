From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Wed, 15 Sep 2021 12:40:42 +0000
Message-ID: <137912.rc709144781@nixpkgs.nixlore.dev>
In-Reply-To: <137912.rc708924282@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.rc708924282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r709144781
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +111,30 @@ let
> [...]
> +        s|/usr/bin/pkexec|/run/wrappers/bin/pkexec|
> +        s|/bin/bash|${bash}/bin/bash|
> +      " "$unpacked/sudo-prompt/index.js"
> +      # delete original .asar file, as the new unpacked is now replacing it
> +      rm -rf "$packed"
> +      # PATCHING GLOBAL SEARCH
> +      # ----------------------
> +      chmod +x resources/app/node_modules/vscode-ripgrep/bin/rg

Because they fix different issues. If we have to revert one of them, for example, we don't want to revert the other one. Or if we want to bisect to search for a fix or a bug, it is important that they are separate.
