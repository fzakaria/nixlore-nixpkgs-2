From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 25 Mar 2026 16:56:33 +0000
Message-ID: <188086.c4128200048@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4128200048
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge  As I understand the above discussion, the main technical choice is between a 9-line Chromium patch which reads the extensions dir from an environment variable (the PR's current approach), and a 1-line Chromium patch that reads it from a static dir outside of `/usr/share`.

If the primary concern is maintenance burden, I would be happy to submit a PR which implements the 1-line patch solution. Also, would it be feasible to do this with `postPatch`? Something like:
```
substituteInPlace chrome/common/chrome_paths.cc --replace "/usr/share/" "/etc/chrome-usr-share/"
```

This would fail silently instead of blocking updates as @primeos was concerned about.

While there are certainly outstanding technical issues, what makes me think that this is partially a consensus problem is that:
- @primeos in his review said
   > We need more feedback/input from people that want to declaratively install extensions (how common is this use case, are there other/better alternatives, does the design fit, etc.)

   This concern goes to a lack of consensus as to whether declaratively managed unpacked extensions are a feature worth supporting on NixOS. Since this review there has been 3.5 years worth of discussion on approaches and workarounds, which clearly indicates interest from at least a vocal subset of the community. Yet, consensus on this part of the issue has still not been reached. This is exactly the sort of deadlock which governance is supposed to resolve.
- The last input from a maintainer was from @networkException saying in part:
   > I don't really see the advantage of having support for extension management in the nixos module

   That was over a year ago, and technical discussion has stalled as the maintainers have since been unresponsive to multiple requests for input on their preferred approach. I interpret this as philosophical opposition to supporting the feature rather than specific outstanding technical concerns which can be addressed by technical discussion.

I'd of course be happy to continue to technical conversations, but it would be nice if we could eventually reach some decision on the philosophical issue. Either the feature is not worth supporting---in which case the PR should be closed so that no more time is wasted considering moot technical issues---or it is worth supporting, in which case there should be some path forward to find a good approach and merge the feature.
