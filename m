From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomodeset required on Linux v5.15.99 with i915 graphics
Date: Mon, 13 Mar 2023 11:43:38 +0000
Message-ID: <220909.c1465991148@nixpkgs.nixlore.dev>
In-Reply-To: <220909@nixpkgs.nixlore.dev>
References: <220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220909#issuecomment-1465991148
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce the problem on a desktop i3-10105 too.  Grabbing the 5.15.101 kernel from the `nixos-22.11-small` channel fixes things while waiting for the full `nixos-21.11` to update:
```
    nixpkgs-small.url = "github:NixOS/nixpkgs/nixos-22.11-small";
```
```
    boot.kernelPackages = inputs.nixpkgs-small.legacyPackages.${pkgs.system}.linuxPackages;
```
