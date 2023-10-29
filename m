From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Simplify `mkDerivation`
Date: Sun, 29 Oct 2023 16:20:23 +0000
Message-ID: <176380.c1784157474@nixpkgs.nixlore.dev>
In-Reply-To: <176380@nixpkgs.nixlore.dev>
References: <176380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176380#issuecomment-1784157474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeOverlayable` wasn't exposed, and wasn't written for this purpose. It just has a very appealing name.

I would recommend not to write more `mkDerivation`-like functions, if possible, and if you do, try to make it so that the implementation of that function is like prepending or appending an "overlay" layer. Otherwise, you will need a new overriding "method" (as in `override` / `overrideAttrs` / `overridePythonAttrs`) and these are notoriously hard to use for beginners and near impossible to get the interaction right when it comes to using these overriding "methods" in arbitrary order.

Similarly, you could see functions as the problem here. These are sequences of
 - overriding opportunity
 - function application
 - overriding opportunity
 - ...
 - function application
 - overriding opportunity

When using layers instead of functions to separate the domains that each piece of logic is about, you don't need to create and manage all these overriding opportunities.

One of the reasons why the module system is easy to use is that it gives you an alternative to overridable functions, namely overridable attributes that all coexist within the same overriding bubble.

Maybe `pkgs/development/em-modules/generic/default.nix` is a good source of inspiration? Perhaps `wrapDerivation` could be exposed somewhere (after some discussion; I don't think the name is helpful; don't hold your breath for that one).
