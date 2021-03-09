From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {fprintd,libfprint}-tod: init, plus libfprint-2-tod1-goodix: init at 0.0.6
Date: Tue, 09 Mar 2021 19:56:26 +0000
Message-ID: <104915.c794376565@nixpkgs.nixlore.dev>
In-Reply-To: <104915@nixpkgs.nixlore.dev>
References: <104915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104915#issuecomment-794376565
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~rebasing this on latest `master` fails the build and the only difference I see so far is ninja version~

~PS: I'm not complaining just trying to test it 😉~

This is how I use it. And it works perfectly! Thanks!
```
{
  services.fprintd = {
    enable = true;
    package = pkgs.fprintd.override {
      libfprint = pkgs.libfprint-tod;
    };
  };
  systemd.services.fprintd.environment = {
    FP_TOD_DRIVERS_DIR = "${pkgs.libfprint-2-tod1-goodix}/usr/lib/libfprint-2/tod-1";
  };
}
```

overlay
```
self: super:
{
  libfprint-tod = super.callPackage ./libfprint-tod { };
  libfprint-2-tod1-goodix = super.callPackage ./libfprint-2-tod1-goodix { };
}
```

PS: `XPS 13 9310`
