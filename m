From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: init at 1.6.0
Date: Mon, 11 Apr 2022 01:16:47 +0000
Message-ID: <167221.rc846883393@nixpkgs.nixlore.dev>
In-Reply-To: <167221.rc845759294@nixpkgs.nixlore.dev>
References: <167221@nixpkgs.nixlore.dev> <167221.rc845759294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167221#discussion_r846883393
X-GitHub-Login: lukegb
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

I got fed up of escaping the text so I decided to match on the prefix and make the line a comment instead; although I'm not _against_ swapping it to be exact.
