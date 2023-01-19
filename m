From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Thu, 19 Jan 2023 15:52:28 +0000
Message-ID: <210075.rc1081471387@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1071464036@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1071464036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1081471387
X-GitHub-Login: SuperSandro2000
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

Depending on if those are just fallback PATHs incase the executables are not already in PATH then suffix would be actually the right choice.


I am not sure if we want to use the packages from DRACUT_PATH or overwrite that in the actual initrd build.
