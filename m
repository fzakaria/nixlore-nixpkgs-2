From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Thu, 20 Jul 2023 20:36:49 +0000
Message-ID: <212430.c1644571268@nixpkgs.nixlore.dev>
In-Reply-To: <212430@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#issuecomment-1644571268
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that it's freeform: can't _move_ those options to `extraOptions`? This has the following benefits:

* defaults are automatically documented in our documentation for free
* we save our descriptions (if the descriptions are actually useful, then `man configuration.nix` >> googling for upstream docs)
* we still have useful type checking at eval-time

while we shouldn't add every single new option to the module, I don't see why we should throw away what we have, especially since these are rather commonly used options.

Also, I'm wondering if we could move - almost - everything from `config` to `extraOptions`? That way we'd also get rid of all the ugly PHP generation stuff.
