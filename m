From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Thu, 27 Jul 2023 02:10:31 +0000
Message-ID: <148947.rc1275655910@nixpkgs.nixlore.dev>
In-Reply-To: <148947.rc1275282963@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev> <148947.rc1275282963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#discussion_r1275655910
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -180,9 +180,10 @@ buildPythonApplication rec {
>      '';
>  
>    installPhase = ''
> +    set -o nounset

I've removed the `set -o nounset` line - adding it to a more central test file should probably go into a separate PR. Relatedly:

- Isn't changing that line going to cause thousands of rebuilds?
- There are several other useful strictness directives; should we try to introduce several/all of the following?

   ```bash
   set -o errexit -o noclobber -o nounset -o pipefail
   shopt -s failglob inherit_errexit
   ```
