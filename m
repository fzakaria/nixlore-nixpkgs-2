From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sun, 02 Oct 2022 22:35:47 +0000
Message-ID: <193903.c1264748962@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264748962
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the manual explicitly documents `name` (https://nixos.org/manual/nixpkgs/unstable/#what-if-your-favourite-vim-plugin-isnt-already-packaged) I don't think it's a good idea to drop `name` unless absolutely necessary, or this will lead to unnecessary breakages on many private packages.

The fact that nixpkgs uses `pname` and `version` isn't a good argument for dropping `name`. Nixpkgs uses a higher standard since it's a public package set, but `buildVimPlugin` is a documented api that is also used outside of nixpkgs.

Using `pname` without a `version` seems like a very bad idea; ideally `buildVimPlugin` should behave like `mkDerivation` regarding package names.
