From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 08 Jul 2022 15:41:29 +0000
Message-ID: <158486.rc916937966@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r916937966
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # https://github.com/apptainer/apptainer/pull/495
> +    defaultToSuid = true;
> +
> +    extraDescription = " (previously known as Singularity)";
> +    extraMeta.homepage = "https://apptainer.org";
> +  }) { };
> +
> +  singularity = callPackage (callPackage ./generic.nix rec {

I've never tried anything like `callPackage (callPackage ...)`

- If we take `.override`, we'll be overriding top-level arguments, i.e. `pname`, etc?
- How do we override nested function's arguments, like `lib`,  `go`, `buildGoModule`, etc?
- Why do we need this?
