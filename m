From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Thu, 27 Oct 2022 17:25:00 +0000
Message-ID: <158079.c1293843479@nixpkgs.nixlore.dev>
In-Reply-To: <158079@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#issuecomment-1293843479
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're taking the effort to rename these might make sense to make them easier to override at the same time? A single list means having to use mkForce when you set it if you want to remove one item from it to replace it.

```
hardware.drivers.packages = {
  mesa = pkgs.mesa.drivers;
  amdvlk = pkgs.amdvlk;
}
```

This way you could cleanly use `hardware.drivers.packages.mesa = lib.mkForce myOverriddenMesa`.

Otherwise this PR removing the separation between the main package and extra packages makes it a little harder to properly override your mesa version without potentially accidentally removing other entries from the list.
