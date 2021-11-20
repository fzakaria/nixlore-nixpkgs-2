From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: set msize to 128KiB
Date: Sat, 20 Nov 2021 18:46:48 +0000
Message-ID: <146783.rc753702621@nixpkgs.nixlore.dev>
In-Reply-To: <146783.patch.e2ab6321ed15@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev> <146783.patch.e2ab6321ed15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783#discussion_r753702621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1177,6 +1177,7 @@ rec {
>    # The default 9P msize value is 8 KiB, which according to QEMU is
>    # insufficient and would degrade performance.
>    # See: https://wiki.qemu.org/Documentation/9psetup#msize
> -  # Use 500 KiB as a conservative default, see also https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-953848731
> -  default9PMsizeBytes = 512000;
> +  # Use 128KiB which is the default in linux 5.15+
> +  # https://github.com/torvalds/linux/commit/9c4d94dc9a64426d2fa0255097a3a84f6ff2eebe
> +  default9PMsizeBytes = 8 * 1024;

I see 8k in here.  If it somehow means 128k, I suppose the comment needs more explanation.
