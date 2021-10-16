From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Sat, 16 Oct 2021 17:47:09 +0000
Message-ID: <141866.rc730292407@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.506c85ab9b9f@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.506c85ab9b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r730292407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xkbcommon/default.nix b/pkgs/development/python-modules/xkbcommon/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libxkbcommon ];
> +  propagatedBuildInputs = [ cffi ];
> +
> +  postBuild = ''
> +    python xkbcommon/ffi_build.py

```suggestion
    ${python.interpreter} xkbcommon/ffi_build.py
```
