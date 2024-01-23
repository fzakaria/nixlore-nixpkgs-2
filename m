From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Tue, 23 Jan 2024 12:07:17 +0000
Message-ID: <179301.c1905901237@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1905901237
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, it's failing everywhere now...

```
tls_stream_integration:
tls_stream_integration ran 1 tests 1 FAILED
Failure 1: Not implemented No system certificate store available in this build
```

Passing `--system-cert-bundle=${cacert}/etc/ssl/certs/ca-bundle.crt` results in a different failure:

```
certstor_system:
System Certificate Store - Find Certificate by SHA1(pubkey) ran 4 tests in 0.00 msec all ok
System Certificate Store - Find Certificate by UTF8 subject DN ran 3 tests in 0.01 msec all ok
System Certificate Store - Find Certificate by subject DN ran 3 tests in 0.01 msec all ok
System Certificate Store - Find Certificate by subject DN and key ID ran 3 tests in 0.01 msec all ok
System Certificate Store - Find Certificates by subject DN and key ID ran 2 tests in 0.01 msec 1 FAILED
Failure 1: System Certificate Store - Find Certificates by subject DN and key ID exactly one certificate produced unexpected result '2' expected '1'
``` 

On my machine, I had to drop `--with-boost` for the build to succeed. I don't think I'm qualified to drop the change in this PR, though.
