From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Thu, 19 Jan 2023 16:21:31 +0000
Message-ID: <210075.rc1081514066@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1071464036@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1071464036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1081514066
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

PATH only gets used for a very short period of time before it gets overwritten by the contents of dracut.conf and DRACUT_PATH iirc (when executing `dracut` I mean, not `dracut-catimage` nor `lsinitrd` which are only helper tools and do not use the framework)

But you're right, I suppose suffix would be better than prefix for DRACUT_PATH. I'll make a PR at some point to change that
