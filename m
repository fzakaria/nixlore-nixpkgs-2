From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Mon, 01 Nov 2021 10:54:25 +0000
Message-ID: <143400.c956130079@nixpkgs.nixlore.dev>
In-Reply-To: <143400@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#issuecomment-956130079
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to highlight that this fixes the following issue:
```
Ssl error:1000007d:SSL routines:OPENSSL_internal:CERTIFICATE_VERIFY_FAILED
```
related to the expiration of Let's Encrypt intermediate certificate.

I've made the same change locally and have verified the issue is the boringssl version bundled with mono (or the bundled certificate store) and that moving to the standalone .NET 5 version fixes it.
