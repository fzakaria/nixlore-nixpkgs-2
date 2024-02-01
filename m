From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 01 Feb 2024 09:26:58 +0000
Message-ID: <225743.c1920881975@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1920881975
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the patches @flokli shared (thanks for that! :tada:), but am getting the following error:
```nix
       error: The option `services.pipewire.package' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/922mdha01rihw0c3y7wlvd7dc8dblqqb-source/modules/hardware/ipu6-softisp/config.nix': <derivation pipewire-1.0.0>
       - In `/nix/store/922mdha01rihw0c3y7wlvd7dc8dblqqb-source': <derivation pipewire-1.0.0>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
However, while I did enable `services.pipewire` in my config, I did not explicitely set a value for `services.pipewire.package`. The error is not very helpful, since I certainly did not define it on top-level of my config.
Forcing the patched package with `lib.mkForce` does not work either. Any pointers which module might have set it? :thinking:
