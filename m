From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make formats work with `buildDocsInSandbox`
Date: Tue, 05 Sep 2023 10:21:55 +0000
Message-ID: <253402.c1706348063@nixpkgs.nixlore.dev>
In-Reply-To: <253402@nixpkgs.nixlore.dev>
References: <253402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253402#issuecomment-1706348063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you got it.

I try to apply the [principle](https://en.wikipedia.org/wiki/Interface_segregation_principle) that if you don't need it, you shouldn't have to evaluate it, and `pkgs` is a bit heavy, even if it's stubbed out, so it seemed relevant. Also I'm aware that splitting interfaces can make the whole thing more fragile as you can now potentially use a wrong combination of these things.

Anyway, so I think I agree and we should probably just improve the `pkgs` stub as you indicate.

In fact I've done this for docs generation in flake-parts, so now I'm wondering why I didn't think of that. Nixpkgs can be a bit idiosyncratic with its requirements sometimes...

https://github.com/hercules-ci/flake.parts-website/blob/415096de9e8927aad56b7e87b7a2ddb7c1a652a2/render/render-module.nix#L34

(anyone) Feel free to copy that `formats` stub, if I don't do it.
