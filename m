From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 30 Apr 2026 06:44:23 +0000
Message-ID: <188086.c4350247281@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4350247281
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `libredirect` hack unfortunately doesn't work, I would like to try to get this discussion moving by again requesting feedback from Chromium maintainers on the `postPatch` idea.

To reiterate, the idea would be to add something like
```
substituteInPlace chrome/common/chrome_paths.cc --replace "/usr/share/" "/etc/chromium/usr-share/"
```

to `postPatch` of the Chromium derivations. This would eliminate the concern raised by @primeos on the maintenance burden of a patch (which from the above discussion is the primary blocker for this PR). The main downside is that it would alter the default behavior of Chromium on non-NixOS distros, but there are several arguments that this would still be an improvement over the status quo:
- The status quo is that a supported feature of Chromium works on every distro except NixOS. If this idea were merged, then the feature would work on every distro but in a non-standard way. It is better for a feature to work in a non-standard way than to not work at all.
- Since `nixpkgs` should have first-class support for NixOS, making `nixpkgs` features work on NixOS should be prioritized over making `nixpkgs` features work outside of NixOS if there is really a binary choice between the two (as seems to be the case here given previous discussion).
- This particular feature---system-wide installation of unsigned extensions---is particularly well-suited to NixOS's declarative management approach compared to other distros: NixOS stands to benefit much more from this feature working than other distros stand to lose from having to use this feature in a non-standard way.

This would be a trivial PR (which I could submit myself), but it would be really great to hear from maintainers first. If I don't get a response for another few months, I can just try submitting the PR and hope that the needed discussion will materialize there.

Chromium maintainers: @networkException @emilylange
