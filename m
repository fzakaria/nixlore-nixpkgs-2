From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 21 May 2021 08:15:39 +0000
Message-ID: <123765.rc636727163@nixpkgs.nixlore.dev>
In-Reply-To: <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r636727163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,24 +1,36 @@
> [...]
>  
> -  extraConfig = "BCACHEFS_FS m";
> +  kernelPatches = [
> +    {
> +      name = "bcachefs-${commit}";
> +      patch = fetchpatch {
> +        name = "bcachefs-${commit}.diff";
> +        url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${commit}&id2=v${lib.versions.major kernel.version}.${lib.versions.minor kernel.version}";

```suggestion
        url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${commit}&id2=v${lib.versions.majorMinor kernel.version}";
```
