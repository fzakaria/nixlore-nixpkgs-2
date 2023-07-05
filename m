From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 05 Jul 2023 15:31:15 +0000
Message-ID: <177272.c1622003720@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1622003720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean `.check` isn't helpful? That's by design, although the name is a bit unfortunate.
The module system is for creating lazy structures that validate "themselves" on the fly. What you need is to check those structures ahead of time without knowing when you'll need them if ever. That's basically a description of strict evaluation, which we can make happen with generous application of `builtins.seq`. However, at that point you are writing somewhat of an imperative program (however simple it is), which is not something that's included in our declarative, lazy description that we have in the module system. So it seems that _something extra_ needs to be specified either way.

I think big module system features are out of scope, and even regardless of that, I think it's fine to keep declaration and checking separate. You could declare the types using the module system, `evalModules` that, and then call `builtins.seq` on the `config` attributes that you can check. If you know that in some attribute of `meta` you can recurse into it (ie no infinite structures such as `pkgs`), then you could use `deepSeq`. Otherwise you have to be a bit more selective with just `seq`.
