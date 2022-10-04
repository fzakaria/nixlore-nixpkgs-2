From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 04 Oct 2022 22:54:05 +0000
Message-ID: <170919.rc987393845@nixpkgs.nixlore.dev>
In-Reply-To: <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev> <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#discussion_r987393845
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/cyrus/default.nix b/pkgs/servers/mail/cyrus/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "--enable-autocreate"
> +    "--enable-idled"
> +    "--enable-murder"
> +    "--enable-replication"
> +    "--enable-unit-tests"
> +    "--with-pidfile=/run/cyrus-master.pid"
> +  ] ++ lib.optional (withHttp || withCalalarmd || withJMAP) "--enable-http"
> +    ++ lib.optional withJMAP "--with-jmap"

```suggestion
    ++ lib.withFeature withJMAP "jmap"
```
