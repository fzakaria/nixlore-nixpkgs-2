From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 20:45:43 +0000
Message-ID: <227420.rc1174461605@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174461605
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/prefetch.sh b/pkgs/development/python-modules/openai-triton/prefetch.sh
> @@ -0,0 +1,38 @@
> [...]
> +  echo "prefetching ${url}..."
> +  hash=$(nix hash to-sri --type sha256 `nix-prefetch-url "$url" --name "$name"`)
> +
> +  echo "    $key = {" >> $hashfile
> +  echo "      name = \"$name\";" >> $hashfile
> +  echo "      url = \"$url\";" >> $hashfile
> +  echo "      hash = \"$hash\";" >> $hashfile
> +  echo "    };" >> $hashfile

maybe
```
cat << EOF >> $hashfile
...
EOF
```
