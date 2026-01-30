From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Fri, 30 Jan 2026 12:58:46 +0000
Message-ID: <205690.c3823630200@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3823630200
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient If you want to do more testing: a bunch of fixes have been merged over the weeks (thanks again to the reviewers/committers!), so I've created a new branch for testing my desktop configuration: https://github.com/SFrijters/nixpkgs/commits/structuredattrs-prs-stacked-staging-2026-02-01

I've just started a rebuild in full hipster mode:
```
nixpkgs.config = {
  fetchedSourceNameDefault = "versioned";
  strictDepsByDefault = true;
  # structuredAttrsByDefault = true; # see edit below
  contentAddressedByDefault = true;
};
```
so let's see what kind of errors remain (or are caused by `strictDepsByDefault = true;`, which I didn't have set before).
~Expected "regressions": anything `qt5`-related: I need to rebase and clean up [that PR](https://github.com/NixOS/nixpkgs/pull/472655) so it's not currently present on my new testing branch.~

Edit 2026-02-01: `strictDepsByDefault = true;` is currently causing a lot more problems for me than `structuredAttrsByDefault = true;`, which is a good thing in terms of this particular issue, but really annoying in terms of my rebuild. So I'm going to drop that option for now. I've also created a new, rebased, testing branch (see above).
