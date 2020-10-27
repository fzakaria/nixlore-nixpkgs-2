From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shiori: harden service with systemd
Date: Tue, 27 Oct 2020 12:37:31 +0000
Message-ID: <99408.rc512656309@nixpkgs.nixlore.dev>
In-Reply-To: <99408.patch.9b0141608cbd@nixpkgs.nixlore.dev>
References: <99408@nixpkgs.nixlore.dev> <99408.patch.9b0141608cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99408#discussion_r512656309
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -39,9 +39,57 @@ in {
>  
>        serviceConfig = {
>          ExecStart = "${package}/bin/shiori serve --address '${address}' --port '${toString port}'";
> +
>          DynamicUser = true;
> -        Environment = "SHIORI_DIR=/var/lib/shiori";
> +        Environment = [ "SHIORI_DIR=/var/lib/shiori" ];

I usually prefer to use attribute sets like so:
```
systemd.services.shiori.environment.SHIORI_DIR = "/var/lib/shiori";
```

Of course either way works.

@bjornfor this PR looks good and has your approval, any reason we should hold back on merging?
