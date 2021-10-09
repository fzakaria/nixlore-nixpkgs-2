From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: handle mkdir(2)
Date: Sat, 09 Oct 2021 10:13:42 +0000
Message-ID: <140784.rc725467532@nixpkgs.nixlore.dev>
In-Reply-To: <140784.patch.864f96cd7fd7@nixpkgs.nixlore.dev>
References: <140784@nixpkgs.nixlore.dev> <140784.patch.864f96cd7fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140784#discussion_r725467532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
> @@ -279,3 +279,10 @@ int system(const char *command)
> [...]
>  }
> +
> +int mkdir(const char *path, mode_t mode)
> +{
> +    int (*mkdir_real) (const char *path, mode_t mode) = dlsym(RTLD_NEXT, "mkdir");
> +    char buf[PATH_MAX];
> +    return mkdir_real(rewrite(path, buf), mode);
> +}

while we are at it:

```suggestion
int mkdir(const char *path, mode_t mode)
{
    int (*mkdir_real) (const char *path, mode_t mode) = dlsym(RTLD_NEXT, "mkdir");
    char buf[PATH_MAX];
    return mkdir_real(rewrite(path, buf), mode);
}

 int mkdirat(int dirfd, const char *path, mode_t mode)
 {
    int (*mkdirat_real) (const char *path, mode_t mode) = dlsym(RTLD_NEXT, "mkdirat");
    char buf[PATH_MAX];
    return mkdirat_real(dirfd, rewrite(path, buf), mode);
 }
```
