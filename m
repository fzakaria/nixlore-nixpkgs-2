From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Tue, 03 Aug 2021 07:05:16 +0000
Message-ID: <124080.c891591682@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-891591682
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something here.
Wouldn't you get the dependents by running 
```
❯ nix-store --query --tree /nix/store/vpscn73ns01r5ahqv8r3h6phxy5q4cgr-test
/nix/store/vpscn73ns01r5ahqv8r3h6phxy5q4cgr-test
└───/nix/store/pcjan45rssdn01cxx3sjg70avjg6c3ni-bash-4.4-p23
    └───/nix/store/pcjan45rssdn01cxx3sjg70avjg6c3ni-bash-4.4-p23 [...]
```

show-derivation would tell you what derivations where used to construct the final derivation, however the input derivations might not be used in the result.

if you use `nix-store --query --tree` does it show any dependency on bootstrap stdenv ?
If there are no direct dependency on bootstrap stdenv is it still a problem ?

since bash 4.4 is built in the stdenv phase I don't think you can remove having the bootstrap as an input derivation.

I'm aware I might be misunderstanding the issue and hope for clarification.
