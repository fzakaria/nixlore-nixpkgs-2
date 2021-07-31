From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox nixExtensions unverified and disabled by firefox
Date: Sat, 31 Jul 2021 06:25:18 +0000
Message-ID: <132042.c890299647@nixpkgs.nixlore.dev>
In-Reply-To: <132042@nixpkgs.nixlore.dev>
References: <132042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132042#issuecomment-890299647
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be coming from this place in firefox's logic:

```nix
XPCOMUtils.defineLazyPreferenceGetter(
  AddonSettings,
  "INSTALL_REQUIREBUILTINCERTS",
  PREF_INSTALL_REQUIREBUILTINCERTS,
  !AppConstants.MOZ_REQUIRE_SIGNING &&
    !AppConstants.MOZ_APP_VERSION_DISPLAY.endsWith("esr")
);
```

Since, on my config, I do not use firefox-esr (or change the policies to have a postfix for that matter as it seems it would do the exact same thing) and the official branding is enabled by default in nixOS, this check fails.
MOZ_REQUIRE_SIGNING needs to be unset, which either require setting it up inside the makeFlags of the package or force disabling the official branding.

I'm recompiling my firefox without branding and will see how that turns out
