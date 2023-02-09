From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Thu, 09 Feb 2023 15:49:40 +0000
Message-ID: <214384.rc1101673755@nixpkgs.nixlore.dev>
In-Reply-To: <214384.rc1101657738@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.rc1101657738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1101673755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -1,46 +1,48 @@
> [...]
>    pname = "libgovirt";
> -  version = "0.3.8";
> +  version = "0.3.9";
>  
>    outputs = [ "out" "dev" ];
>  
> -  src = fetchurl {
> +  src = fetchzip {

As mentioned, I prefer to have the source files directly. It's easier to introspect `libgovirt.src` if it's just a regular tree of files in an output path rather than a file in some arbitrary archive format you need to unpack somewhere first. Fetchzip handles all of that internally.

It also enables some optimisations for users of modern filesystems as source files are cheaply reflinked rather than copied/unpacked.

I also generally prefer to use the most specialised tool for any given task. You could `fetchurl` a tarball off github and that'd work just fine but I'd always prefer to use `fetchFromGitHub` instead. It's the tool you use for Github sources. `fetchzip` is the tool to fetch archives.
