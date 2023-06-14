From: "colino17" <colino17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Wed, 14 Jun 2023 01:24:39 +0000
Message-ID: <232136.c1590294695@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1590294695
X-GitHub-Login: colino17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response. I had tinkered with it after my initial response and came up with a similar solution.

I added this to my config:

```nix
let gasket = config.boot.kernelPackages.callPackage /etc/nixos/packages/coral.nix {}; in
...
{
...
  boot.extraModulePackages = [ gasket ];
...
}
```
And then created a second file at /etc/nixos/packages/coral.nix that was a copy of your default.nix
