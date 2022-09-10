From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eartag: init at 0.2.1
Date: Sat, 10 Sep 2022 17:58:44 +0000
Message-ID: <190693.rc967684416@nixpkgs.nixlore.dev>
In-Reply-To: <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
References: <190693@nixpkgs.nixlore.dev> <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190693#discussion_r967684416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-vNAKGwcvkZ3YdrA0uYTnlyta2az/bmjgCE/6e9NADT0=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs ./build-aux/meson/postinstall.py
> +    chmod +x ./build-aux/meson/postinstall.py

```suggestion
    chmod +x ./build-aux/meson/postinstall.py
    patchShebangs ./build-aux/meson/postinstall.py
```
Isn't patchSheabangs requiring +x bit? Otherwise we might as well drop it.
