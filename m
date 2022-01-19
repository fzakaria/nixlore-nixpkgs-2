From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: add support for `unlink(at)?`, `rmdir`, `mko?stemps?`, `mkd?temp`
Date: Wed, 19 Jan 2022 18:20:44 +0000
Message-ID: <155519.rc788023598@nixpkgs.nixlore.dev>
In-Reply-To: <155519.patch.86783a69c22e@nixpkgs.nixlore.dev>
References: <155519@nixpkgs.nixlore.dev> <155519.patch.86783a69c22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155519#discussion_r788023598
X-GitHub-Login: stephank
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

This assumes trusted input. Are the `rewritten != template` checks in callers somehow guarding against invalid input here?
