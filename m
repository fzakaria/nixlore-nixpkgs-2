From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Mon, 24 Apr 2023 20:49:33 +0000
Message-ID: <228011.rc1175768979@nixpkgs.nixlore.dev>
In-Reply-To: <228011.rc1175761582@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev> <228011.rc1175761582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#discussion_r1175768979
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -17,19 +17,27 @@
> [...]
> +        version = "4.1.8";
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          hash = "sha256-QyU/S0osOhaUzVLTUXhHJxk0yE29Bgyg6CqfkOVp2rM=";
> +        };
> +
> +        doCheck = false;
> +      });

Paperless-ngx itself explicitly uses `django~=4.1`: 
https://github.com/paperless-ngx/paperless-ngx/blob/405769dc976942305533d766afc6a0a872b6cf45/Pipfile#L13

I've just ran it with django 4.2, that seems to have worked out (both building and tests). So I guess we can run it with 4.2 too.
