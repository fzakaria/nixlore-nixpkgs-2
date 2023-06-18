From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 22:00:12 +0000
Message-ID: <238331.c1596280865@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1596280865
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * With [5d8e668](https://github.com/NixOS/nixpkgs/commit/5d8e668d16f7ce7c32399007d3a49a27322ac3ed), the issue described

Wow nice catch.  That is a great example of how unintuitive Nix's function equality is.  It depends on equality of the entire scope, including variables that aren't mentioned in the expressions being compared.  Which means a lot of basic optimizations will change how it behaves.  Bleh.
