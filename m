From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Fri, 23 Jun 2023 10:07:38 +0000
Message-ID: <238331.c1604048319@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1604048319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What remains is dealing with the breaking change better, so to make this PR step 1 of the migration, you could turn the placeholders back into working implementations.

2a6ea4733d74

Sanity test:

```
$ nix-instantiate --eval --expr 'with import ./lib; with systems; with examples; (elaborate gnu64).canExecute (elaborate gnu32)'
trace: warning: 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
true

$ nix-instantiate --eval --expr 'with import ./lib; with systems; with examples; (elaborate gnu32).canExecute (elaborate gnu64)'
trace: warning: 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
false
```

Caveat: we're back to:

```
$ nix-instantiate --eval --expr 'with import ./lib; (systems.elaborate systems.examples.gnu64) == (systems.elaborate systems.examples.gnu64)'
false
```

Whereas

```
$ git revert 2a6ea4733d74
$ nix-instantiate --eval --expr 'with import ./lib; (systems.elaborate systems.examples.gnu64) == (systems.elaborate systems.examples.gnu64)'
true
```
