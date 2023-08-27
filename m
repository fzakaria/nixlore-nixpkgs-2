From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_vintagestory_1.17.11_=E2=86=92_1.18.8?=
Date: Sun, 27 Aug 2023 18:21:22 +0000
Message-ID: <251815.c1694730676@nixpkgs.nixlore.dev>
In-Reply-To: <251815@nixpkgs.nixlore.dev>
References: <251815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251815#issuecomment-1694730676
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's worth backporting anyways. It'll just have to be backported after every update.

Could you use something like
`sudo nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable`

Then in configuration.nix
```
let
  nixpkgs-unstable = import <nixpkgs-unstable> { };
in
{
  environment.systemPackages = [
    pkgs.everythingElse
    nixpkgs-unstable.somePackage
  ];
}
```
