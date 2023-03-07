From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate + strip produces invalid rlib on Darwin
Date: Tue, 07 Mar 2023 09:33:38 +0000
Message-ID: <218712.c1457843928@nixpkgs.nixlore.dev>
In-Reply-To: <218712@nixpkgs.nixlore.dev>
References: <218712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218712#issuecomment-1457843928
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want a fix while we wait for the PR to land, you can add the following overlay:

```nix
(self: super: self.lib.optionalAttrs self.stdenv.hostPlatform.isDarwin {
    buildRustCrate = arg: super.buildRustCrate ({ dontStrip = true; } // arg);
})
```

This breaks using `buildRustCrateForPkgs` from crate2nix but I'm sure someone else can figure out how to fix that...
