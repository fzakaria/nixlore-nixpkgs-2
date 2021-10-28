From: "diefans" <diefans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio seems to be disabled by default in Tor Browser
Date: Thu, 28 Oct 2021 18:15:35 +0000
Message-ID: <93316.c954086053@nixpkgs.nixlore.dev>
In-Reply-To: <93316@nixpkgs.nixlore.dev>
References: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316#issuecomment-954086053
X-GitHub-Login: diefans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading https://nixos.wiki/wiki/Overlays I put my stuff now into `~/.config/nixpkgs/overlays/tor-browser-pulse.nix`
```
self: super: {
  tor-browser-pulse = super.tor-browser-bundle-bin.overrideAttrs (oldAttrs: {
    mediaSupport = true;
    pulseaudioSupport = true;
  });
}
```
```
$ nix-env -qaP | rg tor-browser-pulse
nixos.tor-browser-pulse                                                tor-browser-bundle-bin-10.5.6
```
```
nix-env -iA nixos.tor-browser-pulse
installing 'tor-browser-bundle-bin-10.5.6'
these derivations will be built:
  /nix/store/3s8cwwhjsyvns8amndpws254xggzkhgh-tor-browser-linux64-10.5.6_en-US.tar.xz.drv
  /nix/store/5862bxa84ksma185r5c1si90mgflmr8s-tor-browser-bundle-bin-10.5.6.drv
building '/nix/store/3s8cwwhjsyvns8amndpws254xggzkhgh-tor-browser-linux64-10.5.6_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/10.5.6/tor-browser-linux64-10.5.6_en-US.tar.xz  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   266    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-10.5.6_en-US.tar.xz from any mirror
builder for '/nix/store/3s8cwwhjsyvns8amndpws254xggzkhgh-tor-browser-linux64-10.5.6_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/5862bxa84ksma185r5c1si90mgflmr8s-tor-browser-bundle-bin-10.5.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5862bxa84ksma185r5c1si90mgflmr8s-tor-browser-bundle-bin-10.5.6.drv' failed
```

So tor browser sources are not there anymore... mhhhh... so in that sense I feel nixos is not holding its promises of reliability (caused by external party)
