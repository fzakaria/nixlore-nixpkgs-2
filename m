From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 08:25:34 +0000
Message-ID: <210866.rc1070949605@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070933937@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070933937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070949605
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    url = "http://software.kimmo.suominen.com/${pname}-${version}.tar.gz";
> +    sha256 = "039a140fa11cf153cc4d03e4f753b7ff142cab88ff116b7600ccf9edee81927c";
> +  };
> +
> +  makeFlags = [
> +    "TOOLPATH=${coreutils}/bin:${gnused}/bin:${less}/bin"
> +    "PREFIX=${placeholder "out"}"
> +    "SHELL=${dash}/bin/dash"

It requires a POSIX shell to **run**. My preference for a POSIX shell is `dash` for its smaller size and its ready availability (e.g. on NetBSD there is no `bash` in the base).

On non-Nixpkgs I would just use `#!/bin/sh` and I was not sure at all about what the proper approach would be with Nixpkgs. For example, [on pkgsrc I used this](http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/misc/colorless/Makefile?rev=1.3&content-type=text/x-cvsweb-markup&only_with_tag=MAIN):

```
MAKE_FLAGS+=		SHELL=${TOOLS_PLATFORM.sh}
```

For the Debian packaging I just get `SHELL=/bin/sh` from `make` (although I will be setting it explicitly in the next version of `colorless`).
