From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Fri, 28 Jul 2023 00:37:04 +0000
Message-ID: <148947.rc1276960262@nixpkgs.nixlore.dev>
In-Reply-To: <148947.rc1275282963@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev> <148947.rc1275282963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#discussion_r1276960262
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -180,9 +180,10 @@ buildPythonApplication rec {
>      '';
>  
>    installPhase = ''
> +    set -o nounset

Changing the tests won't cause many rebuilds but fixing the issue will of course.

`set -eu`,`set -o pipefail`, and `shopt -s inherit_errexit` are already set `setup.sh` but for them to be set during the build i guess they should be set in `default-builder.sh`
