From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: add support for `unlink(at)?`, `rmdir`, `mko?stemps?`, `mkd?temp`
Date: Wed, 19 Jan 2022 18:31:08 +0000
Message-ID: <155519.rc788031523@nixpkgs.nixlore.dev>
In-Reply-To: <155519.rc788023598@nixpkgs.nixlore.dev>
References: <155519@nixpkgs.nixlore.dev> <155519.rc788023598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155519#discussion_r788031523
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
> @@ -354,3 +361,117 @@ WRAPPER(int, mkdirat)(int dirfd, const char *path, mode_t mode)
> [...]
> +    return rmdir_real(rewrite(path, buf));
> +}
> +WRAPPER_DEF(rmdir)
> +
> +static void copy_temp_wildcard(char * dest, char * src, int suffixlen) {
> +    int dest_len = strnlen(dest, PATH_MAX);
> +    int src_len = strnlen(src, PATH_MAX);
> +    memcpy(dest + dest_len - (6 + suffixlen), src + src_len - (6 + suffixlen), 6);

`copy_temp_wildcard` is only ever called _after_ the call is forwarded to the real function, and only if the return value is "ok". An invalid input would be rejected by the real function and the shim functions should return immediately.
