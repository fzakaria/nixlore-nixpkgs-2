From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Sat, 15 Aug 2020 07:46:45 +0000
Message-ID: <95331.c674363917@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-674363917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just worried a bit that we clutter `buildRustPackage` with too many different options to do the same thing.
Right now we have `cargoUpdateHook`, `cargoDepsHook`, `unpackPhase` and `cargoPatches`. 
I think the issue is that `cargoDepsHook` and `cargoUpdateHook` only executed in either the fixed-input-derivation or the actual package build. If they would be merged into one hook than you could just do:

```
cargoDepsHook = ''
  cp ${fetchurl { ... }} Cargo.toml
'';
```

or any other modification instead of sed. How does that sound?
