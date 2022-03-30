From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390: mark as broken
Date: Wed, 30 Mar 2022 00:01:43 +0000
Message-ID: <166323.rc838001654@nixpkgs.nixlore.dev>
In-Reply-To: <166323.patch.b376c1ce9df5@nixpkgs.nixlore.dev>
References: <166323@nixpkgs.nixlore.dev> <166323.patch.b376c1ce9df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166323#discussion_r838001654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -67,6 +67,8 @@ rec {
>      sha256_64bit = "09qcdfn4j5jza3iw59wqwgq4a489qf7kx355yssrcahaw9g87lxz";
>      settingsSha256 = "16qqw0jy31da65cdi17y3j2kcdhw09vra7g17bkcimaqnf70j0ni";
>      persistencedSha256 = "1ad81y4qfpxrx0vqsk81a3h0bi1yg8hw5gi5y5d58p76vc8083i9";
> +
> +    broken = with kernel; kernelAtLeast "5.17";

```suggestion
    broken = kernel.kernelAtLeast "5.17";
```
