From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: init at 1.6.0
Date: Fri, 08 Apr 2022 05:55:34 +0000
Message-ID: <167221.rc845759294@nixpkgs.nixlore.dev>
In-Reply-To: <167221.patch.c6fe5d87b752@nixpkgs.nixlore.dev>
References: <167221@nixpkgs.nixlore.dev> <167221.patch.c6fe5d87b752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167221#discussion_r845759294
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +    sha256 = "07mrxbwahkm00n9nvssd6d13p80w333g84cd38bzp0l34nzim5zl";
> +  };
> +
> +  format = "other";
> +
> +  # Make bind address configurable
> +  postPatch = ''
> +    substituteInPlace gunicorn.conf.py --replace "bind = " "# bind = "

should be:
```
substituteInPlace gunicorn.conf.py --replace "bind = f'0.0.0.0:{os.getenv(\"PAPERLESS_PORT\", 8000)}'" ""
```

according to https://github.com/paperless-ngx/paperless-ngx/blob/5ead8de0bb5d4fda08404aacc65d6d3405348d53/gunicorn.conf.py#L3
