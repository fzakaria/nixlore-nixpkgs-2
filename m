From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 09:55:20 +0000
Message-ID: <123046.rc634227759@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc634222332@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc634222332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634227759
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r . $out/lib/paperless-ng
> +    chmod +x $out/lib/paperless-ng/src/manage.py
> +    makeWrapper $out/lib/paperless-ng/src/manage.py $out/bin/paperless-ng \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix PATH : "${path}"

Are you sure you meant that?
It would just prepend the string `path` to $PATH.
