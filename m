From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl unable to establish ssl connections since update to 21.11
Date: Mon, 06 Dec 2021 19:06:17 +0000
Message-ID: <148686.c987084168@nixpkgs.nixlore.dev>
In-Reply-To: <148686@nixpkgs.nixlore.dev>
References: <148686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148686#issuecomment-987084168
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some SSL cert issues too, not sure if they are related. I'm on freshly updated 21.05.

```
$ curl -v 'https://diagnostic.opendns.com'
*   Trying 34.117.80.25:443...
* Connected to diagnostic.opendns.com (34.117.80.25) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (OUT), TLS alert, unknown CA (560):
* SSL certificate problem: unable to get local issuer certificate
* Closing connection 0
....

$ curl -v 'https://www.webtoons.com'
*   Trying 203.104.164.11:443...
* Connected to www.webtoons.com (203.104.164.11) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (OUT), TLS alert, unknown CA (560):
* SSL certificate problem: unable to get local issuer certificate
* Closing connection 0
...

$ sha256sum /etc/ssl/certs/*
80721e0ae70f70606885864a1bca218110476bca60e1a34862ce139561d1203e  /etc/ssl/certs/ca-bundle.crt
80721e0ae70f70606885864a1bca218110476bca60e1a34862ce139561d1203e  /etc/ssl/certs/ca-certificates.crt
$ echo $SSL_CERT_FILE

$
```

`curl.se` works for me. The above `unable to get local issuer certificate` is reproducible in the latest Ubuntu docker image, which makes me think the issue lies somewhere upstream.

At this time, both domains above have incomplete chains: [OpenDNS](https://www.ssllabs.com/ssltest/analyze.html?d=diagnostic.opendns.com) [Webtoons](https://www.ssllabs.com/ssltest/analyze.html?d=www.webtoons.com) but the intermediate certs are described as "DigiCert TLS RSA SHA256 2020 CA1" and "GeoTrust RSA CA 2018" so they don't seem new.

If you are able to reproduce with `curl.se`, post full output with `-v` so we can validate the IP.
