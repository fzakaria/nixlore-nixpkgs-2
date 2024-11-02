From: "daniels" <daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Sat, 02 Nov 2024 13:57:42 +0000
Message-ID: <125260.c2452998516@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-2452998516
X-GitHub-Login: daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is old, but I just noticed how large the ruby closure in nixpkgs has become from ruby_3_2:

```console
$ # Note: nixpkgs-stable is my current pin of nixpkgs-24.05-darwin
$ nix path-info --closure-size --human-readable nixpkgs-stable#ruby_3_2
/nix/store/5isal3br0dg8anzaj3zkgb8kclsv3jcj-ruby-3.2.4   917.1M
$ nix path-info --closure-size --human-readable nixpkgs-stable#ruby_3_1
/nix/store/sl4zvdgpn2xpjncgllqdnnah90fdaix9-ruby-3.1.6   101.9M
```

Before I've used nix ruby only on my developer machine. But my new use case is that I want to build containers using nix dockerTools, and the size of the final image with ruby 3.2 is 3x larger with (y)jit-enabled vs without jit. One of the selling points of building with dockerTools is that it's easy to build really small images ...

I'd love to have a choice of jit/non-jit rubies available from the binary cache.
