From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Tue, 04 Jul 2023 08:49:49 +0000
Message-ID: <218590.c1619818931@nixpkgs.nixlore.dev>
In-Reply-To: <218590@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#issuecomment-1619818931
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it has to do with fixed-output derivations. Since you built the previous version, and the hash was the same, Nix did not build the vendor derivation and thus did not discover a mismatch. Nix will always build with an empty hash. So, you should specify an empty hash whenever you update before testing. This guarantees that you will always see the correct hash.
