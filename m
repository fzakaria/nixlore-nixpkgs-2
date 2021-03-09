From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Tue, 09 Mar 2021 22:24:29 +0000
Message-ID: <115012.rc590769428@nixpkgs.nixlore.dev>
In-Reply-To: <115012.rc586732930@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.rc586732930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r590769428
X-GitHub-Login: KAction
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

I object. It makes building no-pam version on linux harder.
