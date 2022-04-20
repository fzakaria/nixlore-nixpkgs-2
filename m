From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: cleanup
Date: Wed, 20 Apr 2022 20:39:30 +0000
Message-ID: <169136.rc854536154@nixpkgs.nixlore.dev>
In-Reply-To: <169136.rc852134621@nixpkgs.nixlore.dev>
References: <169136@nixpkgs.nixlore.dev> <169136.rc852134621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169136#discussion_r854536154
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -89,22 +91,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> -  passthru = {
> -    updateScript = ./update.py;
> -  };
> -

> You can use the script in nixpkgs

Which still needs a `passthru.updateScript`… There was a new release 4 days ago. I ran `nix-shell maintainers/scripts/update.nix --argstr package bottles` after you merged this PR and no update is performed.
