From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 12:51:21 +0000
Message-ID: <172820.c1356245053@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356245053
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can disable compression for all firmware by overlaying `compressFirmwareXz` to `lib.id` (aka `x: x`), e.g. like so:
```
  nixpkgs.overlays = [ (self: super: {
    compressFirmwareXz = lib.id;
  }) ];
```
