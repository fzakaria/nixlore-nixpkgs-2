From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nexcloud in vhost root and ACME don't work together
Date: Mon, 15 Feb 2021 09:48:01 +0000
Message-ID: <113027.c779100068@nixpkgs.nixlore.dev>
In-Reply-To: <113027@nixpkgs.nixlore.dev>
References: <113027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113027#issuecomment-779100068
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did manually edit the nginx config in the nix store:

```
[root@vpn:~]# grep well-known /nix/store/qndq979xiwbfpr5grs8b8mgqm9vnh2lh-nginx.conf
                location /.well-known/acme-challenge {
                location ^~ /.well-known {
                        location = /.well-known/carddav {
                        location = /.well-known/caldav {
        location ~ ^/(?:\.(?!well-known)|autotest|occ|issue|indie|db_|console) {
```

Then run the acme command as standalone:
```
[root@vpn:~]# /nix/store/bipg1s3jdjg444qjab96pn4ymfwcwmzv-lego-4.0.1/bin/lego '--accept-tos' '--path' '.' '-d' 'sub.domain.tld' '--email' 'user@domain.tld' '--key-type' 'ec256' '--http' '--http.webroot' '/var/lib/acme/acme-challenge' 'run'
2021/02/15 10:43:29 [INFO] acme: Registering account for user@domain.tld
!!!! HEADS UP !!!!

Your account credentials have been saved in your Let's Encrypt
configuration directory at "accounts".

You should make a secure backup of this folder now. This
configuration directory will also contain certificates and
private keys obtained from Let's Encrypt so making regular
backups of this folder is ideal.
2021/02/15 10:43:29 [INFO] [sub.domain.tld] acme: Obtaining bundled SAN certificate
2021/02/15 10:43:30 [INFO] [sub.domain.tld] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz-v3/10886815402
2021/02/15 10:43:30 [INFO] [sub.domain.tld] acme: Could not find solver for: tls-alpn-01
2021/02/15 10:43:30 [INFO] [sub.domain.tld] acme: use http-01 solver
2021/02/15 10:43:30 [INFO] [sub.domain.tld] acme: Trying to solve HTTP-01
2021/02/15 10:43:36 [INFO] [sub.domain.tld] The server validated our request
2021/02/15 10:43:36 [INFO] [sub.domain.tld] acme: Validations succeeded; requesting certificates
2021/02/15 10:43:37 [INFO] [sub.domain.tld] Server responded with a certificate.
```

So it works.
