From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HTTPie ignores system certificates
Date: Fri, 11 Aug 2023 18:16:25 +0000
Message-ID: <94666.c1675188705@nixpkgs.nixlore.dev>
In-Reply-To: <94666@nixpkgs.nixlore.dev>
References: <94666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94666#issuecomment-1675188705
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `httpie` package uses the certificate bundle provided by `python3Packages.certifi`, which is already patched to use the default system certificates from the `cacert` package:

https://github.com/NixOS/nixpkgs/blob/9034b46dc4c7596a87ab837bb8a07ef2d887e8c7/pkgs/development/python-modules/certifi/default.nix#L27-L31

Adding a certificate via the `security.pki.certificateFiles` option successfully overrides the `cacert` package—

https://github.com/NixOS/nixpkgs/blob/9034b46dc4c7596a87ab837bb8a07ef2d887e8c7/nixos/modules/security/ca.nix#L9-L13

—but only for the generation of `/etc/ssl/certs/ca-certificates.crt`. Other packages that depend on `cacert` don’t use the override and thus fail to respect the configuration.

As a workaround, setting [`NIX_SSL_CERT_FILE`](https://github.com/NixOS/nixpkgs/blob/9034b46dc4c7596a87ab837bb8a07ef2d887e8c7/pkgs/development/python-modules/certifi/default.nix#L23-L24) has the desired effect:

```console
$ NIX_SSL_CERT_FILE='/etc/ssl/certs/ca-certificates.crt' http 'https://example.localhost/'
HTTP/1.1 200 OK
```
