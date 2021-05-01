From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Sat, 01 May 2021 19:25:18 +0000
Message-ID: <120617.c830681984@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830681984
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could replace [`(if isList value then value else [value])`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-lib.nix#L116) with 

```nix
(if isList value then
  (if value == [] then [""] else value)
else [value])
```
