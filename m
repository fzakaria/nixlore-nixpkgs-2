From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire 0.3.77 (upstream) pavucontrol and plasma-pa device duplication
Date: Wed, 16 Aug 2023 07:51:50 +0000
Message-ID: <249179.c1680132405@nixpkgs.nixlore.dev>
In-Reply-To: <249179@nixpkgs.nixlore.dev>
References: <249179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249179#issuecomment-1680132405
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do something like 

```nix
services.pipewire.package = pkgs.pipewire.overrideAttrs(old: {
    patches = old.patches ++ [ pkgs.fetchpatch({
        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/820ca90705ae78124958f1b96de3bdc7889c2d1e.diff";
        hash = "";  # fill this in with the hash you get when it fails
    }) ];
});
```
