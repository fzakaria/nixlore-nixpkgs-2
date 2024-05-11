From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 00:24:48 +0000
Message-ID: <143820.rc1597313238@nixpkgs.nixlore.dev>
In-Reply-To: <143820.r2050973030@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.r2050973030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597313238
X-GitHub-Login: lf-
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

technically this allows bad clients to do invariant violations of https://www.gnu.org/software/make/manual/html_node/POSIX-Jobserver.html since we don't look if the character is `+`, which clients must give us back given that they are only ever given `+`.

another thought I have is that we could conceivably see "link jobs" be a separate token type, but this protocol has no way of asking for those. I don't really mind that much, because the present protocol is simple and self-contained, but it is something I noticed.
