From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: split mount, login and swap utils into their own outputs
Date: Mon, 12 Jun 2023 17:04:17 +0000
Message-ID: <236463.rc1226973749@nixpkgs.nixlore.dev>
In-Reply-To: <236463.patch.eb0b0131ceac@nixpkgs.nixlore.dev>
References: <236463@nixpkgs.nixlore.dev> <236463.patch.eb0b0131ceac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236463#discussion_r1226973749
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -106,6 +111,18 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> +    moveToOutput bin/mount "$mount"
> +    moveToOutput bin/umount "$mount"
> +    ln -svf "$mount/bin/"* $bin/bin/

I'm generally fearful of bash globs. I know this works as expected, but nonetheless is this fear too paranoid in this case?
