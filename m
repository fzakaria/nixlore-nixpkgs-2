From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: allow not overriding ca bundle
Date: Fri, 16 Jun 2023 14:38:11 +0000
Message-ID: <238091.c1594803934@nixpkgs.nixlore.dev>
In-Reply-To: <238091@nixpkgs.nixlore.dev>
References: <238091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238091#issuecomment-1594803934
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe we should create a parallel trust bundle that only includes the trusted certs, rather than trying to bundle the trust bits for OpenSSL. That probably means a change to buildcatrust...

In your PR description you say it's openssl choking on this - is actually openssl or is it syncplay or one of its dependencies parsing the cert outside of using OpenSSL to do it?
