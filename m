From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Fri, 01 Jan 2021 03:38:21 +0000
Message-ID: <104758.rc550725872@nixpkgs.nixlore.dev>
In-Reply-To: <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev> <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#discussion_r550725872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'asttokens==' 'asttokens>='
> +    substituteInPlace setup.py \
> +      --replace 'subprocess.check_output("git rev-parse HEAD".split())' "' '"
> +    substituteInPlace setup.py \
> +      --replace 'commithash.decode("utf-8").strip()' "'069936fa3fee8646ff362145593128d7ef07da38'"

```suggestion
    substituteInPlace setup.py \
      --replace 'asttokens==' 'asttokens>=' \
      --replace 'subprocess.check_output("git rev-parse HEAD".split())' "' '" \
      --replace 'commithash.decode("utf-8").strip()' "'069936fa3fee8646ff362145593128d7ef07da38'"
```
