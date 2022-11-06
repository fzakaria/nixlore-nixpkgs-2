From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 23:14:16 +0000
Message-ID: <198470.rc1014910598@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014872143@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014872143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014910598
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,35 @@ in {
>  
>    options.services.nextcloud = {
>      enable = mkEnableOption (lib.mdDoc "nextcloud");
> +
> +    enableBrokenCiphersForSSE = mkOption {
> +      type = types.bool;
> +      default = false;

I see two views:

### Some users are not going to read the changelog

They update, stumble on all their files being broken, rage on NixOS yada yada, someone tell them this is written in changelog, and they say something on : never break user data or whatever even if their data is somewhat still fine except if they do extra manipulations which kill their data (and they will accuse NixOS to not do the right thing™ — whatever).

### Some users read the changelog

They see that we set OpenSSL 1.x as default for SSE backward compatibility people, they are not interested into that, and they disable it right away during upgrade.
It is an extra manual step during their upgrade, but it's fine ; worst case, they blame NixOS to not be sufficiently proactive on security posture : well, it is always an equilibrium between broken and secure.

---

Personally, I prefer forcing NC on 3.x for the next release and I do not think it is hard to fix it even if you discover that all your files are non-decrypting on your upgrade. Stumbling and looking for Internet yield answer quite quickly.
Though, it requires you to notice the journal logs.

At the same time, I see the scenario of the first heading happening so easily, and we may have people with corrupted data because they tried to force decryption or did something strange, and, yes, people do not read nixpkgs warnings (I remember someone over social media complaining about something even if the warning was ~explicit.)

I don't think there is a good choice anyway, given what I exposed above. If someone has a strong feeling about this and is followed by enough contributors, we can implement that?
