From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Thu, 20 May 2021 14:06:34 +0000
Message-ID: <123765.rc636139051@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc635740631@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc635740631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r636139051
X-GitHub-Login: ghost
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

The patch is definitely applied more than once without removing it from the passed kernelPatches. I get that you're confirming because it does not make sense to me either. ^^
