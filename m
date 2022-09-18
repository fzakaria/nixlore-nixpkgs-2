From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix acme dns-01 example
Date: Sun, 18 Sep 2022 22:47:30 +0000
Message-ID: <190052.rc973791603@nixpkgs.nixlore.dev>
In-Reply-To: <190052.rc973784133@nixpkgs.nixlore.dev>
References: <190052@nixpkgs.nixlore.dev> <190052.rc973784133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190052#discussion_r973791603
X-GitHub-Login: winterqt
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

Yes, this would not work at all due to this -- single quotes don't expand anything.

@JasonWoof Did you test this at all? I ask since it shouldn't work without double quotes here.

Happy to merge once you fix this.
