From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 18:44:57 +0000
Message-ID: <202526.rc1035145618@nixpkgs.nixlore.dev>
In-Reply-To: <202526.patch.baeda76307c3@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev> <202526.patch.baeda76307c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#discussion_r1035145618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -16,6 +16,10 @@ rec {
>        autoModules = true;
>        target = "bzImage";
>      };
> +    gcc = {
> +      # this should match the microarchitecture level of lib.systems.architectures.features.default
> +      arch = "x86_64-v2";

Setting this brings gcc's march to from default to x86_64-v2 but now we also need gcc's system features. I am going to add a commit which sets those by default and I think we need to backport this single commit if merged to at least 22.11 and 22.05 otherwise you can no longer use your remote builders and would get an error message along the lines of 

```
error: a 'x86_64-linux' with features {gccarch-x86_64-v2} is required to build '/nix/store/jgjvwxzk4a8qc4wnn2hqqvsx02c6ywf6-bootstrap-stage0-glibc-bootstrap.drv', but I am a 'x86_64-linux' with features {gccarch-broadwell, gccarch-haswell, gccarch-ivybridge, gccarch-sandybridge, gccarch-skylake, gccarch-westmere}
```
