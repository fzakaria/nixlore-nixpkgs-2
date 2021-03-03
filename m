From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Wed, 03 Mar 2021 07:48:02 +0000
Message-ID: <110742.c789513115@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#issuecomment-789513115
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek that seems as expected, since the only gain here is saving the indirection from fold to foldr (as `fold = foldr;` in lists.nix).

What might be reasonable is going through the replacements and seeing where things definitely would be equivalent under `foldl` (that is, when the binary operation and the initial element form a monoid).
