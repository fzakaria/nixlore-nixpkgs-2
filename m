From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 11 Oct 2024 11:15:09 +0000
Message-ID: <225743.c2407190419@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2407190419
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I can see myself finally!
This commit solves it (for me): https://github.com/matejc/nixpkgs/commit/eaa51a774359554e342c9407e3358ca42ae58062

If you want to try out, cherry-pick it to unstable/master of nixpkgs and add to nixos configuration:

```
      hardware.ipu6 = {
        enable = true;
        platform = "ipu6ep";
      };
      boot.kernelPackages = pkgs.linuxPackages_6_11;
```

PS: I tried only with kernel 6.11
