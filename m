From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Wed, 26 May 2021 11:19:28 +0000
Message-ID: <123765.rc639630550@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc635740631@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc635740631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r639630550
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,18 +1,29 @@
> [...]
> +      name = "bcachefs-${commit}";
> +      patch = fetchpatch {
> +        name = "bcachefs-${commit}.diff";
> +        url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${commit}&id2=v${lib.versions.major kernel.version}.${lib.versions.minor kernel.version}";
> +        sha256 = diffHash;
> +      };
> +      extraConfig = "BCACHEFS_FS m";
> +    }; in [ bcachefs-patch ] ++ lib.remove bcachefs-patch kernelPatches;

So this is tricky to do, but I have a commit here https://github.com/xaverdh/nixpkgs/commit/85e2a3809aff54970065d22d4aa23f57b1d4f03a on top of the changes in https://github.com/NixOS/nixpkgs/pull/123401 that should hopefully work (didn't test yet).
