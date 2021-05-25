From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Tue, 25 May 2021 15:32:51 +0000
Message-ID: <123765.rc638913043@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc635740631@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc635740631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r638913043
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

I still can't really find out why this is necessary but I will leave it in for now given that there's precedent in the rt kernel (where I originally got it from). Maybe @orivej, who first introduced the pattern, can shed some light.
