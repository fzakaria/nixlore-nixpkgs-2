From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-facebook: init at 0.3.1
Date: Fri, 10 Sep 2021 17:12:27 +0000
Message-ID: <136716.rc706343296@nixpkgs.nixlore.dev>
In-Reply-To: <136716.rc706262889@nixpkgs.nixlore.dev>
References: <136716@nixpkgs.nixlore.dev> <136716.rc706262889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136716#discussion_r706343296
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +
> +    cat <<-END >$out/bin/mautrix-facebook
> +    #!/bin/sh
> +    PATH=${python3}/bin PYTHONPATH="$PYTHONPATH" exec python -m mautrix_facebook "\$@"

Yeah, we should reference python exactly, I'll update that.. I copied this pythonpath setting from another mautrix package and it looks reasonable to me 🤷
