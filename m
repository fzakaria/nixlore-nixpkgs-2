From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Tue, 08 Aug 2023 18:16:48 +0000
Message-ID: <229542.c1670087438@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1670087438
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm also trying this for the first time, so please bear with me if the question is stupid, but I'm using almost the same config in the documentation, including the `mkForce null` for the revision, and I'm finding this error:

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/z2j4abagl1vmpfyddwx9qghics1adk4d-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```

Is this related to the `supportedFeatures` attribute defined in `nix.buildMachines`? The items are different though... The only difference would be that I'm not exactly using the same revision for the `nixpkgs` input and the definition is not copied verbatim but modified a bit (having the module in a separate file, things like that). How could I know more about this error so I can fix it?

In case you want to check, I'm trying to use the builder from this `darwinSystem`: https://github.com/DavSanchez/nix-dotfiles/blob/bc03e0c18b807ed6a21bbb6714ec369a476ecb72/flake.nix#L141

Thanks!
