From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Wed, 26 May 2021 07:32:09 +0000
Message-ID: <123765.rc639470974@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc635740631@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc635740631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r639470974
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

The issue appears to be, that the code in the `boot.kernelPackages` option assumes that the `kernelPatches` attribute of a kernel coincides with the one that was passed into the function generating it. In cases where we modify `kernelPatches` like it happens here, this does not hold.
