From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchance: Fix issues with qt not being patched
Date: Tue, 13 Jun 2023 23:11:52 +0000
Message-ID: <236767.rc1228793220@nixpkgs.nixlore.dev>
In-Reply-To: <236767.rc1224590154@nixpkgs.nixlore.dev>
References: <236767@nixpkgs.nixlore.dev> <236767.rc1224590154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236767#discussion_r1228793220
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/patchance/default.nix b/pkgs/applications/audio/patchance/default.nix
> @@ -29,6 +30,9 @@ buildPythonApplication rec {
>  
>    postFixup = ''
>      wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath"
> +    for file in $out/bin/*; do
> +      wrapQtApp "$file"

When I remove the loop, I get the "could not find xcb" error. (The same error as #228223)
