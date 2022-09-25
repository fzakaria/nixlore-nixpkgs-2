From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: Fix compatibility for openssl 3
Date: Sun, 25 Sep 2022 19:33:39 +0000
Message-ID: <192930.c1257263438@nixpkgs.nixlore.dev>
In-Reply-To: <192930@nixpkgs.nixlore.dev>
References: <192930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192930#issuecomment-1257263438
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What kind of problem do you want to fix here?

The only info I'm finding on that flag is from the [NodeJS release notes](https://nodejs.org/en/blog/release/v17.0.0/):

> If you hit an ERR_OSSL_EVP_UNSUPPORTED error in your application with Node.js 17, it’s likely that your application or a module you’re using is attempting to use an algorithm or key size which is no longer allowed by default with OpenSSL 3.0. A command-line option, --openssl-legacy-provider, has been added to revert to the legacy provider as a temporary workaround for these tightened restrictions.

Doesn't sound like we want to enable this? Usually there are good reasons for deprecation in TLS algorithms.
