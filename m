From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 03:58:08 +0000
Message-ID: <127736.c868942099@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-868942099
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next error on the list is
```
 if [ -z "${NIX_SSL_CERT_FILE:-}" ] && [ "${IN_NIX_SHELL:-}" != "impure" ]; then
                                                                           ^
/nix/store/cp0fim6w0wzp4cm9vfrsg52dwinihjjg-bootstrap-stage3-stdenv-darwin/setup:676: fatal: strict_errexit only allows simple commands (got command.Sentence). Hint: use 'run'.
```

I think it calls for a [[ instead of [, I'm going to try this
