From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Mon, 16 Jan 2023 18:36:57 +0000
Message-ID: <210075.rc1071508183@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1071464036@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1071464036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1071508183
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    ]}
> +    wrapProgram $out/bin/dracut-catimages --set PATH ${lib.makeBinPath [
> +      coreutils
> +      cpio
> +      findutils
> +      gzip
> +    ]}
> +    wrapProgram $out/bin/lsinitrd --set PATH ${lib.makeBinPath [

Note that only `DRACUT_PATH` actually seems to be used for initrd stuff, in addition to paths specified in dracut.conf (not `PATH` which gets overwritten early in the script)
