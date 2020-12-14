From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 14 Dec 2020 11:56:04 +0000
Message-ID: <104658.c744391774@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-744391774
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the flake I used to test fcitx5:

```nix
{
  inputs.nixpkgs.url = github:poscat0x04/nixpkgs/add-fcitx5;

  outputs = { self, nixpkgs , ... }:
  let
    system = "x86_64-linux";
  in
    {
      defaultPackage.${system} = with nixpkgs.legacyPackages.${system};
      fcitx5-wrapped.override {
        addons = [ fcitx5-rime ];
      };
    };
}
```
