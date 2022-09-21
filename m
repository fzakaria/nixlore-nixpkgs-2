From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix acme dns-01 example
Date: Wed, 21 Sep 2022 18:31:36 +0000
Message-ID: <190052.rc976862559@nixpkgs.nixlore.dev>
In-Reply-To: <190052.rc973784133@nixpkgs.nixlore.dev>
References: <190052@nixpkgs.nixlore.dev> <190052.rc973784133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190052#discussion_r976862559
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

I thought you had found a bug until I looked at my in-production working version, and saw that it was working with single quotes. Then I figured out why it works this way :)
