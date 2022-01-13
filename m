From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:55:14 +0000
Message-ID: <154764.rc783931188@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783931188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    --replace "Pillow==8.3.*" "Pillow>=8.3.0" \
> +    --replace "psycopg2==2.8.*" "psycopg2>=2.8.0" \
> +    --replace "cryptography==3.*" "cryptography>=3.0" \
> +    --replace "requests==2.25.*" "requests>=2.25.0"
> +    # don't use Server Mode (can be overridden later)
> +    substituteInPlace pkg/pip/setup_pip.py \
> +    --replace "req = req.replace('psycopg2', 'psycopg2-binary')" "req = req" \
> +    --replace "builtins.SERVER_MODE = None" "builtins.SERVER_MODE = False"

```suggestion
      --replace "Pillow==8.3.*" "Pillow>=8.3.0" \
      --replace "psycopg2==2.8.*" "psycopg2>=2.8.0" \
      --replace "cryptography==3.*" "cryptography>=3.0" \
      --replace "requests==2.25.*" "requests>=2.25.0"
    # don't use Server Mode (can be overridden later)
    substituteInPlace pkg/pip/setup_pip.py \
      --replace "req = req.replace('psycopg2', 'psycopg2-binary')" "req = req" \
      --replace "builtins.SERVER_MODE = None" "builtins.SERVER_MODE = False"
```
