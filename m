From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Distrust TrustCor root certificates
Date: Tue, 06 Dec 2022 19:38:00 +0000
Message-ID: <204795.c1339910935@nixpkgs.nixlore.dev>
In-Reply-To: <204795@nixpkgs.nixlore.dev>
References: <204795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204795#issuecomment-1339910935
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work properly.

```
$ openssl crl2pkcs7 -nocrl -certfile /nix/store/cxi9k611663pmvrga90ld7q4d551q71g-nss-cacert-3.83/etc/ssl/certs/ca-bundle.crt | openssl pkcs7 -print_certs -text -noout | grep Subject: | grep TrustCor
        Subject: C=PA, ST=Panama, L=Panama City, O=TrustCor Systems S. de R.L., OU=TrustCor Certificate Authority, CN=TrustCor ECA-1
        Subject: C=PA, ST=Panama, L=Panama City, O=TrustCor Systems S. de R.L., OU=TrustCor Certificate Authority, CN=TrustCor RootCert CA-1
        Subject: C=PA, ST=Panama, L=Panama City, O=TrustCor Systems S. de R.L., OU=TrustCor Certificate Authority, CN=TrustCor RootCert CA-2
```
