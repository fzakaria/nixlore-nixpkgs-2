From: "siflfran" <siflfran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prosody lacks ACME integration, requiring manual reload to avoid expired certificates
Date: Sat, 16 Aug 2025 13:52:22 +0000
Message-ID: <133904.c3193682357@nixpkgs.nixlore.dev>
In-Reply-To: <133904@nixpkgs.nixlore.dev>
References: <133904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133904#issuecomment-3193682357
X-GitHub-Login: siflfran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working around it for now with this in my `configuration.nix`:
> 
> let
>   fqdn = "nh2.me";
> in
> {
>   systemd.services.prosody.requires = [ "acme-finished-${fqdn}.target" ];
>   systemd.services.prosody.after = [ "acme-finished-${fqdn}.target" ];
> }

Just for reference, this trick still works but the name of the acme-finished unit has changed, as of 2d0a48912550 you need something like this:

```
  systemd.services.prosody.requires = [ "acme-order-renew-${fqdn}.service" ];
  systemd.services.prosody.after    = [ "acme-order-renew-${fqdn}.service" ];
```
