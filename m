From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix acme dns-01 example
Date: Mon, 19 Sep 2022 23:21:47 +0000
Message-ID: <190052.rc974760726@nixpkgs.nixlore.dev>
In-Reply-To: <190052.rc973784133@nixpkgs.nixlore.dev>
References: <190052@nixpkgs.nixlore.dev> <190052.rc973784133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190052#discussion_r974760726
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/doc.xml b/nixos/modules/security/acme/doc.xml
> @@ -249,18 +249,19 @@ systemd.services.dns-rfc2136-conf = {
> [...]
> +    while read x y; do if [ "$x" = "secret" ]; then secret="''${y:1:''${#y}-3}"; fi; done &lt; /var/lib/secrets/dnskeys.conf
>  
>      cat &gt; /var/lib/secrets/certs.secret &lt;&lt; EOF
>      RFC2136_NAMESERVER='127.0.0.1:53'
>      RFC2136_TSIG_ALGORITHM='hmac-sha256.'
>      RFC2136_TSIG_KEY='rfc2136key.example.com'
> -    RFC2136_TSIG_SECRET='your secret key'
> +    RFC2136_TSIG_SECRET='$secret'

It works with single quotes. That's how it is in the version I'm using.

The single quotes don't interfere with $secret expanding.  bash expands variables in that whole line because it's within a  <<EOF section
