From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Sat, 16 Oct 2021 17:47:29 +0000
Message-ID: <141866.rc730292450@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.6128cbe13641@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.6128cbe13641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r730292450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libinput libxkbcommon pixman udev wayland wlroots ];
> +  propagatedBuildInputs = [ cffi pywayland xkbcommon ];
> +
> +  postBuild = ''
> +    python wlroots/ffi_build.py

```suggestion
    ${python.interpreter} wlroots/ffi_build.py
```
