From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 13 Dec 2025 23:17:14 +0000
Message-ID: <225743.c3649912613@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3649912613
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kshen000 I'm not sure why that fails on your machine, as it's passing on the 25.11 release branch and the failure doesn't appear related to the overlay.

Maybe you can just disable gtksourceview's tests to proceed? Try adding this to nixpkgs.overlays in your config:

```nix
(final: prev: {
  gtksourceview5 = prev.gtksourceview5.overrideAttrs (oa: {
    doCheck = false;
  });
})
```
