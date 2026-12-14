From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_dms_1.8.0_=E2=86=92_1.9.1?=
Date: Mon, 14 Dec 2026 03:21:43 +0000
Message-ID: <602168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602168
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214032143.1_C79UpGLgWlPcvw33l3dFASb_64SIi3zgu53RRQ4BE@z>

### Package name

dms

### Version in unstable

1.9.0 (soon 1.9.1 hopefully)

### Version in stable

1.8.0

### Reasoning for backport

1.8.0 has a security issue and several regressions compared to 1.7.2, the version nixos 26.05 used.

Security bug: https://github.com/anacrolix/dms/security/advisories/GHSA-h5jq-gj49-prj7

The regression I ran into upgrading from nixos 26.05 to 26.11 was that thumbnails stopped working for me with 1.8.0. This is mentioned briefly in [the changelog](https://github.com/anacrolix/dms/blob/master/CHANGELOG.md) and in the description of anacrolix/dms#200, which is the PR that fixes both this and the security issue.

Symlinks also don't work in 1.8.0, and this is only fixed in 1.9.1 (anacrolix/dms#203). I use them sometimes. Finally, anacrolix/dms#193 was another regression according to an AI.

This would mean backporting https://github.com/NixOS/nixpkgs/pull/594992 (more important) and https://github.com/NixOS/nixpkgs/pull/599701 (less important, but still fixes a regression I care about).

### Notify maintainers

@claes @NickCao

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602168
