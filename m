From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Wed, 10 Mar 2021 23:46:20 +0000
Message-ID: <115121.rc591961891@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc589734807@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc589734807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r591961891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "0l1plfsfh2ixhlzg3hqqvjj42z7g422718a9kgbh7b4p882n71x7";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ ffmpeg libjpeg libpng ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" ''libdir="/lib"'' ];

> This is another case where I wrote it this way originally, but nixfmt changed it to this.

Yet another reason to use nixpkgs-fmt.

> Can you point me to a tool you're using or a document I can refer to so that we can avoid the back and forth on formatting nits?

nixpkgs-fmt does not enforce such formatting changes but it will also not revert the current way.

Double single quotes is reserved for multiline strings and single line strings should use double quotes.
```
''
...
''

"..."
```
