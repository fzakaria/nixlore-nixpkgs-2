From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Wed, 09 Jun 2021 14:17:08 +0000
Message-ID: <126372.rc648353134@nixpkgs.nixlore.dev>
In-Reply-To: <126372.patch.6c48964a0de5@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev> <126372.patch.6c48964a0de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#discussion_r648353134
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
> @@ -73,8 +74,12 @@
>          next;
>      }
>  
> +    # split by last occuring minus
> +    my ($name, $version) = split(/-([^-]+)$/, $pkgName);

Looks pretty good. I went and looked at how Nix does this:

https://github.com/NixOS/nix/blob/7c90552879da4d1df99b50c85e94201981e60123/src/libstore/names.cc#L22-L38

This catches cases where the version contains a hyphen, like `foo-bar-baz-1.0-rc3`. We could match this behavior with a slightly more advanced regex:
```
^(?P<name>.*?)(-(?P<version>[0-9].*))?$
```
this makes the version start with the first - separated section which starts with a digit. However, Nix's behavior is not strictly always correct either. For example, Nix would consider `font-adobe-utopia-75dpi-1.0.4`'s version to be `75dpi-1.0.4`.

My opinion in this case is it is in these edge cases it is advantageous to be on the side of to having _more_ information in the `version` field and less in the `name` field, but that is just my very low stakes opinion.

_edit: I think it is also advantageous to, when possibly, stick to the "standard" way Nix does it. However, again, not blocking on this and just a minor opinion._
