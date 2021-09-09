From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Thu, 09 Sep 2021 07:51:12 +0000
Message-ID: <136902.rc705078257@nixpkgs.nixlore.dev>
In-Reply-To: <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r705078257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    substituteInPlace plyer/platforms/linux/storagepath.py \
> +      --replace \
> +        "except KeyError:" "except (KeyError, IndexError, FileNotFoundError):" \
> +      --replace \
> +        "return PATHS[name]" "return self._get_home_dir() + PATHS[name]" \
> +      --replace \
> +        $'directory = self._get_from_user_dirs("DOCUMENT")' \
> +        $'directory = self._get_from_user_dirs("DOCUMENTS")'

```suggestion
      --replace "except KeyError:" "except (KeyError, IndexError, FileNotFoundError):" \
      --replace "return PATHS[name]" "return self._get_home_dir() + PATHS[name]" \
      --replace $'directory = self._get_from_user_dirs("DOCUMENT")' \
        $'directory = self._get_from_user_dirs("DOCUMENTS")'
```
