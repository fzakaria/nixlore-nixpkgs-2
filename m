From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: init plugins compatibility
Date: Tue, 31 Jan 2023 06:25:12 +0000
Message-ID: <213486.rc1091499892@nixpkgs.nixlore.dev>
In-Reply-To: <213486.rc1090439384@nixpkgs.nixlore.dev>
References: <213486@nixpkgs.nixlore.dev> <213486.rc1090439384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213486#discussion_r1091499892
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/wrapper.nix b/pkgs/applications/emulators/craftos-pc/wrapper.nix
> @@ -0,0 +1,63 @@
> [...]
> +  }:
> +  let
> +    # All arguments besides the input and output binaries (${craftos-pc}/bin/craftos and
> +    # $out/bin/craftos). These are used by the darwin specific makeWrapper call
> +    # used to wrap $out/Applications/CraftOS-PC.app/Contents/MacOS/craftos as well.
> +    mostMakeWrapperArgs = lib.strings.escapeShellArgs ([ "--inherit-argv0"
> +    ] ++ (lib.lists.flatten (map
> +      # For every script in the `scripts` argument, add the necessary flags to the wrapper

I can't find an alternative.
