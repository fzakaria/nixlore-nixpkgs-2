From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Allow any or no protocol
Date: Thu, 19 Aug 2021 17:14:42 +0000
Message-ID: <134782.rc692332541@nixpkgs.nixlore.dev>
In-Reply-To: <134782.rc692183581@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev> <134782.rc692183581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782#discussion_r692332541
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -467,10 +467,6 @@ in
>      ];
>  
>      assertions = [
> -      {

To be honest, the module has IMAP already enabled by default. So to trip this assertion you have to explicitly disable IMAP and at that point it's more than likely you don't want to fetch mail from that server, unless you meant to only allow POP3 but didn't know to enable it - perhaps because you assumed that POP3 was enabled by default too.

Making this a warning creates would create noise every time we build our smarthosts and our submission servers, I'd not be happy with this.

To me it seems wanting to run an authenticating mail relay/submission server is way more likely than wanting to run a dedicated POP3 server...
