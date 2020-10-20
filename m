From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why aren't certificates from security.pki used in the cacert package or some fetchers?
Date: Tue, 20 Oct 2020 15:26:26 +0000
Message-ID: <101119.c712934779@nixpkgs.nixlore.dev>
In-Reply-To: <101119@nixpkgs.nixlore.dev>
References: <101119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101119#issuecomment-712934779
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#8247 only discusses applications, whereas this is about a fetcher.

Fetchers aren't builds and cryptographic keys inherently need to be mutable and unreproducible, because you always need the latest ones. Nix needs to acknowledge this and provide fetchers with an up to date cacert bundle, such as (presumably) the system certificate bundle.

Purity is not a concern for fetchers so we can make the system certificates available in the sandbox as long as the derivation is fixed-output.

This should be a Nix sandbox feature. It can't be solved properly in nixpkgs alone.
@expipiplus1 would you mind creating an issue on the nix repo?
