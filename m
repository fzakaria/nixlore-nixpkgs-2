From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow unsetting ssl_ciphers
Date: Mon, 26 Oct 2020 04:38:06 +0000
Message-ID: <101737.c716298478@nixpkgs.nixlore.dev>
In-Reply-To: <101737@nixpkgs.nixlore.dev>
References: <101737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101737#issuecomment-716298478
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current output of https://ssl-config.mozilla.org/#server=nginx&version=1.19.3&config=modern&openssl=1.1.1g&guideline=5.6 (nginx & openssl versions from nixos-unstable):
```
server {
    listen 443 ssl http2;
    listen [::]:443 ssl http2;

    ssl_certificate /path/to/signed_cert_plus_intermediates;
    ssl_certificate_key /path/to/private_key;
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;  # about 40000 sessions
    ssl_session_tickets off;

    # modern configuration
    ssl_protocols TLSv1.3;
    ssl_prefer_server_ciphers off;

    # HSTS (ngx_http_headers_module is required) (63072000 seconds)
    add_header Strict-Transport-Security "max-age=63072000" always;

    # OCSP stapling
    ssl_stapling on;
    ssl_stapling_verify on;

    # verify chain of trust of OCSP response using Root CA and Intermediate certs
    ssl_trusted_certificate /path/to/root_CA_cert_plus_intermediates;

    # replace with the IP address of your resolver
    resolver 127.0.0.1;
}
```

Note the lack of `ssl_ciphers`.

https://github.com/mozilla/ssl-config-generator/issues/53 is an issue on the Mozilla repo with more info about why this isn't needed.

cc @emilazy @Mic92 who edited our default ciphers in https://github.com/NixOS/nixpkgs/pull/81891 and
