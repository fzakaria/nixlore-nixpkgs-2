From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Sun, 22 Nov 2020 01:08:16 +0000
Message-ID: <103902.rc528264537@nixpkgs.nixlore.dev>
In-Reply-To: <103902.patch.8854b8251177@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev> <103902.patch.8854b8251177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#discussion_r528264537
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/spamassassin.nix b/nixos/modules/services/mail/spamassassin.nix
> @@ -126,6 +126,8 @@ in
>      };
>  
>      systemd.services.sa-update = {
> +      wants = [ "network-online.target "];
> +      after = [ "network-online.target "];

```suggestion
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
```
