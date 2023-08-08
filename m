From: "ldtjcdrs" <ldtjcdrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Tue, 08 Aug 2023 18:31:35 +0000
Message-ID: <229542.c1670105086@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1670105086
X-GitHub-Login: ldtjcdrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I'm also trying this for the first time, so please bear with me if the question is stupid, but I'm using almost the same config in the documentation, including the `mkForce null` for the revision, and I'm finding this error:
> 
> ```
> error: a 'aarch64-linux' with features {} is required to build '/nix/store/z2j4abagl1vmpfyddwx9qghics1adk4d-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
> ```

Make sure you are setting
```nix
virtualisation.host.pkgs = nixpkgs.legacyPackages.aarch64-darwin;
```
