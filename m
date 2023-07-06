From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: preserve meta attributes
Date: Thu, 06 Jul 2023 00:47:03 +0000
Message-ID: <239658.c1622748163@nixpkgs.nixlore.dev>
In-Reply-To: <239658@nixpkgs.nixlore.dev>
References: <239658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239658#issuecomment-1622748163
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that this MR broke my wifi on a raspberrypi CM4 (and it might affect others too)

Diffing a good vs bad NixOS closure gave me:

```
rtl8723bs-firmware: ∅ → 2017-04-06, +35.7 KiB
rtl8761b-firmware: ∅ → ε, +15.9 KiB
```

For whatever reason, this change resulted in the wrong firmware being selected for my device? FWIW I've currently pinned my Linux kernel to 5.15.84-1.20230106 so I'm not sure if this has any impact.

For anyone else who stumbles upon this, you can get unblocked by applying the following overlay:
```nix
(final: prev: {
  compressFirmwareXz = firmware: prev.compressFirmwareXz (builtins.removeAttrs firmware [ "meta" ]);
})
```
