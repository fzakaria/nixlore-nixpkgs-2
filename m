From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Fri, 30 Jun 2023 18:17:07 +0000
Message-ID: <240170.rc1248156354@nixpkgs.nixlore.dev>
In-Reply-To: <240170.rc1247977455@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev> <240170.rc1247977455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#discussion_r1248156354
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "CONF=${plat}" ] ++ (if plat == "osx-cocoa" then [ "CC=clang" ] else []);
>  
> -  # TODO: macos
> -  makeFlags = [ "CONF=unix" ];
> +  postPatch = ''
> +    substituteInPlace gui-cocoa/Makefile --replace 'ibtool' '/usr/bin/ibtool'

Yup, this is doing the opposite of what we would normally use it for. This is part of the issues with using a tool that requires the full fledged XCode graphical program (and not just the command line variant). This along with the sandbox modification make it such that this build will use the systems installed XCode.

This pattern was copied from vulkan-tools at the suggestion of Lily Foster in element. And while not exactly the best solution, the xcode dependency means that hydra and other caches will not be able to build it anyway. Perhaps a comment explaining this case would be good?
