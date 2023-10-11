From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use makeOverridable for buildImage family of functions
Date: Wed, 11 Oct 2023 21:01:24 +0000
Message-ID: <208944.c1758533976@nixpkgs.nixlore.dev>
In-Reply-To: <208944@nixpkgs.nixlore.dev>
References: <208944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208944#issuecomment-1758533976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. If you look at the definition of `makeOverridable` it appears to go to special effort to make this work (as long as you use `lib.functionArgs` rather than `builtins.functionArgs`) but I agree, I can't get it to work like that either:

```
nix-repl> let lib = (import ./. {}).lib; in lib.functionArgs (lib.makeOverridable ({foo, bar ? "ahoy"}: { abc = "${foo}+${bar}";} ))
{ }
```
