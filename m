From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge ungoogled-chromium back into the chromium expressions?
Date: Fri, 06 Nov 2020 10:51:44 +0000
Message-ID: <102965.c723015167@nixpkgs.nixlore.dev>
In-Reply-To: <102965@nixpkgs.nixlore.dev>
References: <102965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102965#issuecomment-723015167
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if chromium build succeeds but ungoogle-chromium does not. Is chromium going to be blocked then?

No, I definitely don't want to delay security updates for Chromium. See my 2nd drawback above for a proposed solution.

> chromium maintainers should not be required to fix other packages unless they're fine with it, of course.

Yeah, I'm the Chromium maintainer and I really don't want more work. Right now my only/main concern is the build time required to test `ungoogle-chromium`. My main hope is that they're similar enough so that we don't really need to test `ungoogled-chromium` for minor changes. And testing bigger changes might be possible with the help of @danielfullmer or Hydra.

> When was this undone, and why?

See https://github.com/NixOS/nixpkgs/pull/76082#pullrequestreview-335436810 (former Chromium maintainer), https://github.com/NixOS/nixpkgs/pull/76082#issuecomment-582523994, and https://github.com/NixOS/nixpkgs/pull/76082#issuecomment-618954927 (click on "my delayed opinion").

Also one more important thing regarding this issue/discussion: @squalus would you perform timely security updates (i.e. <1-2 days after the a new ungoogled-chromium patchset is available) if we'd merge `ungoogled-chromium` back into the `chromium` expressions (since it should then take way less time / only require running an update script and testing it)? Or does the patchset even change for minor/patch releases of Chromium (if not I could update both at once until the next major release)?

Also regrading the backports to the stable NixOS release: I think we should either mark `ungoogled-chromium` as insecure or @squalus would have to backport his own PRs for security updates.
