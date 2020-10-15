From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 15 Oct 2020 19:24:06 +0000
Message-ID: <91121.rc505785277@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc505299488@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc505299488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505785277
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/snakeoil-certs.nix b/nixos/tests/common/acme/server/snakeoil-certs.nix
> @@ -1,172 +1,37 @@
> [...]
> -    qQqdgvxZ9MNwwMv9QVDZEnaaew3/oWOSmQGAai4hrc7gLMLJmIxzgfd5P6Dr06e4
> -    2zwsMuI8Qh/IDqu/CfmFYvaua0FEeyAtpoID9Y/KPM7fu9bJuxjZ6kqLVFkEi9nF
> -    /rCMchcSA8N2z/vLPabpNotO7OYH3VD7aQGTfCL82dMlp1vwZ39S3Z1TFLLh3MZ+
> -    BYcAv8kUvCV6kIdPAXvJRSQOJUlJRV7XiI2mwugdDzMx69wQ0Zc1e4WyGfiSiVYm
> -    ckSJ/EkxuwT/ZYLqCAKSFGMlFhad9g1Zyvd67XgfZq5p0pJTtGxtn5j8QHy6PM6m
> -    NbjvWnP8lDU8j2l3eSG58S14iGs=
> -    -----END CERTIFICATE-----
> -  '';

Okay, [here is the working PoC](https://gist.github.com/aszlig/a836d25a467b354732506cc77499f56a) (checked several times with `nix-build --check`). However implementing this in a sane™ way is not so easy, since Go's crypto library tries to prevent determinism via [`randutil.MaybeReadByte`](https://golang.org/pkg/crypto/internal/randutil/#MaybeReadByte).

So we either need to copy & paste a deterministic version (which just doesn't use `randutil.MaybeReadByte`) of [`rsa.GenerateMultiPrimeKey`](https://golang.org/src/crypto/rsa/rsa.go?s=8519:8607#L246) into `minica` or "simply" patch go (which I did in the PoC). The latter has the advantage that it would also work if we'd want to have eg. ECDSA certs, while we'd need to create another copy for the former.

Maybe a better way to implement this would be to find a crypto library which doesn't *try* to prevent determinism and use that to generate the certs/keys.

Of course, another question here is the way we expose this, since we certainly don't want people to use this for other purposes than testing but on the other side I think it's useful to have this generally available for all sorts of tests.

And the last issue - which certainly is a bigger one that's even more prevalent with the hardcoded certificates - is certificate expiry, which `minica` sets to [100 years for the CA root certificate](https://github.com/jsha/minica/blob/a0b8b091a61f0563f7bb558ece8419149d8fc994/main.go#L144) and to [2 years and 30 days for every server certificate](https://github.com/jsha/minica/blob/a0b8b091a61f0563f7bb558ece8419149d8fc994/main.go#L254). One way out of this would be if run our VM tests with a fixed time in general, but that's something for another pull request... ;-)
