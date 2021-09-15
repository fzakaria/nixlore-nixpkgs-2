From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Wed, 15 Sep 2021 14:26:00 +0000
Message-ID: <137912.rc709242911@nixpkgs.nixlore.dev>
In-Reply-To: <137912.rc708926894@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.rc708926894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r709242911
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +111,30 @@ let
> [...]
> +      # we unpack directly into the same name without .asar ending,
> +      # which is adapted from hacking-skype-tutorial https://www.codepicky.com/hacking-electron-restyle-skype/
> +      unpacked="resources/app/node_modules"
> +
> +      ${nodePackages.asar}/bin/asar extract "$packed" "$unpacked"
> +      # we change paths to pkexec and bash
> +      # as described here https://github.com/NixOS/nixpkgs/blob/fc553c0bc5411478e2448a707f74369ae9351e96/pkgs/tools/misc/etcher/default.nix#L49y
> +      sed -i "

Yeah, in this case you want substituteInPlace
