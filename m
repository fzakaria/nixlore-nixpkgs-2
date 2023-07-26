From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Wed, 26 Jul 2023 07:37:36 +0000
Message-ID: <245185.c1651144767@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1651144767
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS stores the root certificates in the keychain, and while you can export them to a certificate bundle file, most software on macOS will read and write the certificates in the keychain, and not expect a certificate bundle file. nixpkgs packages expect a certificate bundle file either in a hardcoded location or pointed at by `NIX_SSL_CERT_FILE` or similar environment variables. The `cacert` will set up hooks to set that environment variable.

I think whether this works or not / how it works makes sense or not depends on how you're using nix on darwin:
1. as an environment manager like adsf, nvm, rvm
2. as a system package manager like brew
3. with nix-darwin as a system configuration manager like.. jamf I guess?

Nix / nixpkgs on darwin has a couple of these situations.
