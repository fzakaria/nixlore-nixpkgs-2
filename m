From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: fix build
Date: Wed, 05 Jan 2022 03:06:27 +0000
Message-ID: <153520.c1005343047@nixpkgs.nixlore.dev>
In-Reply-To: <153520@nixpkgs.nixlore.dev>
References: <153520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153520#issuecomment-1005343047
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the resource to test *this* currently :-(

Have you tried fetchpatch the upstream fix?

```nix
patches = attrs.patches or [ ] ++ [
  # CppunitTest_sc_subsequent_filters_test2: fix test depending on current year
  # https://gerrit.libreoffice.org/c/core/+/127364
  # Should be included in next stable release
  (fetchpatch {
    url = "https://github.com/LibreOffice/core/commit/4f448763825f4e906d221d9e1059ea344d7a1ad1.patch";
    sha256 = "sha256-3fgxcgGDMp/zbZ+0nAlZC+skZZmBbU7O74G5aPV67M0=";
  })
  # CppunitTest_sc_subsequent_filters_test2: check format instead of string
  # https://gerrit.libreoffice.org/c/core/+/127776
  # Should be included in next stable release
  (fetchpatch {
    url = "https://github.com/LibreOffice/core/commit/d5f36648643399ad63006a97a1f58b81690ccddf.patch";
    sha256 = "sha256-IOvY92jYxF8kH3IrNL5FlUSLAF04XOBglVhsF8I+/EU=";
  })
];
```

**Edit:** update gerrit.libreoffice.org link (use the one that targets the libreoffice-7-2 branch).
**Update:** Happy to see the upstream patches works. @TredwellGit Can you update the PR to include these patches instead?
