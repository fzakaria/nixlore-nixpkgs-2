From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cyrus_sasl: fix build
Date: Sun, 10 Dec 2023 07:37:22 +0000
Message-ID: <235377.c1848883847@nixpkgs.nixlore.dev>
In-Reply-To: <235377@nixpkgs.nixlore.dev>
References: <235377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235377#issuecomment-1848883847
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it overkill? The only thing my PR changes is dropping this one commit:

https://github.com/cyrusimap/cyrus-sasl/commit/c2bd3afbca57f176d8c650670ce371444bb7fcc0

This commit adds a function already provided by version of openssl we are using. With dynamic linking that is unfortunately silently ignored, with static linking it is duplicate symbol. https://www.openssl.org/docs/man3.0/man3/HMAC.html

Note the following:

```
The following functions have been deprecated since OpenSSL 3.0, and can be hidden entirely by defining OPENSSL_API_COMPAT with a suitable version value, see openssl_user_macros(7):
```

Clearly cyrus upstream was trying to support building with openssl in no-deprecated mode, but failed to take into the account how static linking works.
