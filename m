From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 14:13:19 +0000
Message-ID: <133537.rc735125024@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735125024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db/default.nix b/pkgs/misc/cups/drivers/foomatic-db/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  # sed-substitute indirection is more robust
> +  # against characters in paths that might need escaping
> +  postPatch = ''
> +    sed 's|^(S?BINSEARCHPATH=).+$|\1"@PATH@"|g' -Ei configure.ac
> +    sed 's|^(DATASEARCHPATH=).+$|\1"@DATA@"|g'  -Ei configure.ac
> +    substituteInPlace configure.ac --subst-var PATH
> +    substituteInPlace configure.ac --subst-var-by DATA "${placeholder "out"}/share"

```suggestion
    substituteInPlace configure.ac \
      --subst-var PATH \
      --subst-var-by DATA "${placeholder "out"}/share"
```
