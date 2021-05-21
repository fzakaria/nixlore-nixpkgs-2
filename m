From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 21 May 2021 08:16:06 +0000
Message-ID: <123765.rc636727420@nixpkgs.nixlore.dev>
In-Reply-To: <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r636727420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,24 +1,36 @@
> [...]
> -    rev = "6a505b63ed3003faf5000f19fd08bbd477d93fbc";
> -    sha256 = "1rf34gzv9npafp1c3i6lymk3b0gnqp4rb0wl33pw6yrpgnsry3cc";
> -  };
> +  argsOverride = {
> +    version = "${kernel.version}-${date}";
> +    extraMeta = {
> +      branch = "master";
> +      hydraPlatforms = []; # Should the testing kernels ever be built on Hydra?

```suggestion
```
If hydra can build them sure, why not?
