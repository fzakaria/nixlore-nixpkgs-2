From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 29 May 2020 19:21:49 +0000
Message-ID: <89178.rc432687635@nixpkgs.nixlore.dev>
In-Reply-To: <89178.patch.a27789287831@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.patch.a27789287831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r432687635
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -900,4 +890,13 @@ in
>        services.postfix.mapFiles.client_access = checkClientAccessFile;
>      })
>    ]);
> +
> +  imports = [
> +   (mkRemovedOptionModule [ "services" "postfix" "sslCACert" ]
> +     "services.postfix.sslCACert was replaced by services.postfix.clientTlsCAFile. In case you intend to add trusted server CA use services.postfix.config.")

```suggestion
     "services.postfix.sslCACert was replaced by services.postfix.clientTlsCAFile. In case you intend to add trusted server CA use services.postfix.extraConfig.")
```
