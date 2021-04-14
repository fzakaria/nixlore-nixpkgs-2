From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: init at 79
Date: Wed, 14 Apr 2021 17:27:13 +0000
Message-ID: <98052.rc613439622@nixpkgs.nixlore.dev>
In-Reply-To: <98052.patch.bd4b3619d874@nixpkgs.nixlore.dev>
References: <98052@nixpkgs.nixlore.dev> <98052.patch.bd4b3619d874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98052#discussion_r613439622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pigpio/default.nix b/pkgs/applications/misc/pigpio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0wgcy9jvd659s66khrrp5qlhhy27464d1pildrknpdava19b1r37";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace '$(DESTDIR)/opt/pigpio/cgi' '$(DESTDIR)/$(prefix)/cgi'
> +    substituteInPlace Makefile --replace 'ldconfig' '# ldconfig'

```suggestion
    substituteInPlace Makefile \
      --replace '$(DESTDIR)/opt/pigpio/cgi' '$(DESTDIR)/$(prefix)/cgi' \
      --replace 'ldconfig' '# ldconfig'
```
