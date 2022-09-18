From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix acme dns-01 example
Date: Sun, 18 Sep 2022 22:34:12 +0000
Message-ID: <190052.rc973784133@nixpkgs.nixlore.dev>
In-Reply-To: <190052.patch.7e5617aa7a04@nixpkgs.nixlore.dev>
References: <190052@nixpkgs.nixlore.dev> <190052.patch.7e5617aa7a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190052#discussion_r973784133
X-GitHub-Login: m1cr0man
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

Slight change: Should be using double quotes here since you want the var from the shell

```suggestion
    RFC2136_TSIG_SECRET="$secret"
```
