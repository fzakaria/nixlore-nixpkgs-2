From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 06:44:06 +0000
Message-ID: <181723.rc933934894@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913794@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933934894
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ gtest ];
> +  # this fails inside of the sandbox due to missing access
> +  # to the FUSE device
> +  GTEST_FILTER = "-tools.everything";
> +
> +  meta = with lib; {
> +    description = "A fast high compression read-only file system";

This feels like a very much unneeded nitpick, considering this is copy-pasted from the description from the repository.
