From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Wed, 03 Mar 2021 19:52:39 +0000
Message-ID: <115012.rc586732930@nixpkgs.nixlore.dev>
In-Reply-To: <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r586732930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +  configureFlags = [
> +    "--sbindir=\${out}/bin"
> +    "--localstatedir=/var"
> +    "--with-pid-dir=/run"
> +    "--with-mantype=man"
> +    "--with-libedit=yes"
> +    "--disable-strip"
> +    (if pam != null then "--with-pam" else "--without-pam")

```suggestion
    (if stdenv.isLinux then "--with-pam" else "--without-pam")
```

Now all ``pam = if stdenv.isLinux then pam else null;`` can be removed.
