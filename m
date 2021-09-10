From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-facebook: init at 0.3.1
Date: Fri, 10 Sep 2021 15:12:06 +0000
Message-ID: <136716.rc706262889@nixpkgs.nixlore.dev>
In-Reply-To: <136716.patch.33bbe582996d@nixpkgs.nixlore.dev>
References: <136716@nixpkgs.nixlore.dev> <136716.patch.33bbe582996d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136716#discussion_r706262889
X-GitHub-Login: expipiplus1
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

Would it be better to `exec ${python3}/bin/python ...` rather than nuking PATH?
