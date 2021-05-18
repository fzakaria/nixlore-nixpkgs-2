From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 12:41:06 +0000
Message-ID: <123426.rc634337922@nixpkgs.nixlore.dev>
In-Reply-To: <123426.rc634264414@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.rc634264414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634337922
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/preload.c b/pkgs/applications/graphics/sane/backends/brscan5/preload.c
> @@ -0,0 +1,182 @@
> [...]
> +FILE* fopen(const char* path, const char* mode)
> +{
> +  char buf[PATH_MAX];
> +	FILE* (*_fopen) (const char*, const char*) = dlsym(RTLD_NEXT, "fopen");
> +
> +	return _fopen(rewrite(path, buf), mode);
> +}
> +

Re-indented file.
