From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 18 Aug 2022 18:48:13 +0000
Message-ID: <186975.rc949489229@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.f301a74c435d@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.f301a74c435d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r949489229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -257,20 +258,19 @@ pullImage {
>  
>  - `sha256` is the checksum of the whole fetched image. This argument is required.
>  
> -- `os`, if specified, is the operating system of the fetched image. By default it's `linux`.
> -
> -- `arch`, if specified, is the cpu architecture of the fetched image. By default it's `x86_64`.
> +The host information (arch and cpu variant if available) will be used to fetch the correct image. The target os is set to `linux` by default and can't be changed to another os.

`target` has a specific meaning in the context of cross compilation, where it's only relevant when compiling a compiler.

```suggestion
The host information (arch and cpu variant if available) will be used to fetch the correct image. You can fetch images for a different platform by using the Nixpkgs cross compilation functionality.
```

I don't think we have to warn about the missing functionality if there is any.

Seems to be `GOOS` actually https://github.com/opencontainers/image-spec/blob/main/config.md#properties
