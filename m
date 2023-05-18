From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upterm bin not found
Date: Thu, 18 May 2023 15:59:27 +0000
Message-ID: <232588.c1553272505@nixpkgs.nixlore.dev>
In-Reply-To: <232588@nixpkgs.nixlore.dev>
References: <232588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232588#issuecomment-1553272505
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it help if you add `upterm` to your `systemPackages`? i.e.
```nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [ upterm ];
}
```
I am guessing that `services.uptermd.enable` enables the `uptermd` server locally, which might not be what you intended to do.
