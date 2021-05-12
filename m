From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.8.0 -> 1.9.1
Date: Wed, 12 May 2021 01:00:25 +0000
Message-ID: <121828.c839353998@nixpkgs.nixlore.dev>
In-Reply-To: <121828@nixpkgs.nixlore.dev>
References: <121828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121828#issuecomment-839353998
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that: 

```nix
  my_1password = pkgs._1password.overrideAttrs (oldAttrs: rec {
    unpackPhase = ''
      xar -xf $src
      zcat op.pkg/Payload | cpio -i
    '';
  });
```

fixes things for me. I'll maybe see if I can open a PR for this.

Edit: https://github.com/NixOS/nixpkgs/pull/122662
