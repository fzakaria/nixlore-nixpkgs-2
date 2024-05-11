From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 13:10:39 +0000
Message-ID: <143820.rc1597446718@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597313238@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597313238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597446718
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,463 @@
> [...]
> +}
> +
> +static void jobserver_write(fuse_req_t req, fuse_ino_t ino, const char* buf, size_t size, off_t off,
> +        fuse_file_info* fi)
> +{
> +    auto& ctx = *fi_ctx(fi);
> +
> +    size = std::min<size_t>(size, ctx.tokens_held);

tracking this is not really useful at this point, we'd say? like, we can report it, but all information that could help debug anything is already long gone.
