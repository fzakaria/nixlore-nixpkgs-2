From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 18:42:05 +0000
Message-ID: <90624.rc441066251@nixpkgs.nixlore.dev>
In-Reply-To: <90624.rc441034362@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.rc441034362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441066251
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = let unzipdir = "virtual_ans3"; in ''
> +      mkdir -p $out
> +      cp -R ${unzipdir}/* $out/
> +      ln -s $out/${startScript} $out/bin/virtual-ans
> +  '';
> +
> +  startScript = if stdenv.isx86_32 then "START_LINUX_X86"

The startup script

1. Unwraps symlinks

2. Picks a platform-appropriate binary

3. Passes `boot.pixcode` as an argument to the binary.

I'm not sure what we gain by not using the script. Even if the symlink unwrapping turns out to be unnecessary, we'd still need to reproduce picking the binary and passing the boot code to it. And I have no idea what has to be done for Darwin (in case someone wants get that to work). So it seems simplest just to use the script provided for whatever architecture we happen to be on.
