From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Sun, 22 Nov 2020 13:37:39 +0000
Message-ID: <103902.rc528336889@nixpkgs.nixlore.dev>
In-Reply-To: <103902.rc528264537@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev> <103902.rc528264537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#discussion_r528336889
X-GitHub-Login: pkern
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

Sorry, I have no idea how this happened. Fixed.
