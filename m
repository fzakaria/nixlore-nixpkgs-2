From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Thu, 18 Jan 2024 21:31:54 +0000
Message-ID: <243023.c1899234880@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1899234880
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we consider
```bash
echo -n "$text" > "$target"
```
to be part of the (theoretical) `installPhase`, the current `checkPhase` would essentially be `installCheckPhase`, and there's nothing to modify or check before the installation.

To add `installCheckPhase`, the backward-compatible way would be making `checkPhase` an alias to `installCheckPhase`.

Hope that no one would attempt to pass `nativeInstallCheckInputs` to `<pkg>.overrideAttrs` of the result derivation.
