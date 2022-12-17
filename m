From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 18:43:21 +0000
Message-ID: <172820.c1356382670@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356382670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect you could make the override above conditional by approach similar to:
```nix
compressFirmwareXz = firmware: if myBlacklistPredicate firmware then firmware else super.compressFirmwareXz firmware;
```
