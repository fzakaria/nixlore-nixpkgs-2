From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Wed, 07 Jan 2026 04:09:14 +0000
Message-ID: <205690.c3717243969@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3717243969
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters The issue come from `allowedRequisites = []` in the [compress firmware utility](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/kernel/compress-firmware.nix).

To reproduce:
```bash
nom-build -E '
  let
    pkgs = (import ./. {
      config.structuredAttrsByDefault = true;
    });
  in
    pkgs.compressFirmwareZstd pkgs.alsa-firmware
'
```
