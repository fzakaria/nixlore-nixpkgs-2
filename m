From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Fri, 12 Aug 2022 19:08:54 +0000
Message-ID: <182069.c1213432500@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1213432500
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the linked issues, the problem currently is that Firefox and Discord use different versions of nss (`nss_latest` 3.81 and `nss` 3.68.4 respectively), **and** the Discord wrapper adds its version of nss to LD_LIBRARY_PATH but the Firefox wrapper doesn't, so the Discord one wins and Firefox is unhappy.

Adding `nss_latest` to LD_LIBRARY_PATH in the Firefox wrapper fixes the problem, as can be tested with this overlay:
```nix
self: super: {
  firefox = super.firefox.overrideAttrs (old: {
    libs = old.libs + ":" + lib.makeLibraryPath [ pkgs.nss_latest ];
  });
}
```

Now, the thing I just realised is that adding this to the `firefox-unwrapped` wrapper won't solve the issue, because the `wrapFirefox` wrapper ignores that wrapper and wraps `firefox-unwrapped/bin/.firefox-wrapped` directly. So we'd need to add it to the `wrapFirefox` wrapper instead, but this wrapper is also used by other applications and I'm not sure those applications need or want `nss_latest` in their LD_LIBRARY_PATH...
