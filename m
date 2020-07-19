From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: init at v0.31.0
Date: Sun, 19 Jul 2020 18:23:31 +0000
Message-ID: <93330.c660686956@nixpkgs.nixlore.dev>
In-Reply-To: <93330@nixpkgs.nixlore.dev>
References: <93330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93330#issuecomment-660686956
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to test the build fast without using `nixos-rebuild build``on my git branch of nixpkgs ?

If you are in the top-level nixpkgs directory, you can run

```
nix-build -A kpt
```

This will build the derivation and create a `result` symlink to the output. You can then peek around in `result/` and e.g. run `result/bin/kpt`. Although I rarely use it, you can also use nix-shell. E.g.:

```
nix-shell -I nixpkgs=. --pure -p kpt
```

Which will put you in a development shell as if `kpt` was a dependency (so you can also run it).

Finally, there is nixpkgs-review, which also builds any package dependent on the package that you changed (though of course, that is less important for a new package).
