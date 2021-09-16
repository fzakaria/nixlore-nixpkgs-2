From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Thu, 16 Sep 2021 18:28:58 +0000
Message-ID: <137912.rc710372928@nixpkgs.nixlore.dev>
In-Reply-To: <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r710372928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +111,18 @@ let
> [...]
> +      # this is a fix for "save as root" functionality
> +      packed="resources/app/node_modules.asar"
> +      unpacked="resources/app/node_modules"
> +      ${nodePackages.asar}/bin/asar extract "$packed" "$unpacked"
> +      substituteInPlace $unpacked/sudo-prompt/index.js \
> +        --replace "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
> +        --replace "/bin/bash" "${bash}/bin/bash"
> +      rm -rf "$packed"

If this does not exist we should error, please remove the -f.
