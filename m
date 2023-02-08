From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Wed, 08 Feb 2023 20:25:39 +0000
Message-ID: <144170.c1423195220@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-1423195220
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For others running into this, slapping this into the derivation code worked for my issue:

```
  installPhase =  ''
    ${pkgs.sd}/bin/sd --string-mode '$${"{prefix}//nix/store"}' '/nix/store' **/*.pc
  '';
```

It should be pretty robust against false-positives, although it only works when the prefix is literally "prefix"
