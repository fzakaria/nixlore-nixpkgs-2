From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 15:57:48 +0000
Message-ID: <251706.r1613699774@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#pullrequestreview-1613699774
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your effort to update `mozc`! I've been trying to do this myself as well, but couldn't figure out how to package a Bazel project.

Unfortunately, I'm not familiar enough with either bazel or `mozc` to offer help with the hash issue, but I do have a suggestion/request.

`mozc`can optionally be built with `mozc_emacs_helper`, which is a helper programs that enables integration of `mozc` with Emacs.

Currently, `mozc_emacs_helper` can be built and installed with `ibus-engines.mozc`. But now that you factored out `mozc` as a standalone package, I think it makes more sense for `mozc_emacs_helper` to be provided by this new `mozc` package rather than by `ibus-engines.mozc` after this PR is merged.

Reading the build instructions in the `mozc` repo, adding these lines should build `mozc` with `mozc_emacs_helper`. I tested this on my laptop and it seems to be working correctly.

What do you think of these changes?

PS: I have never submitted a review on GitHub before, I'm sorry if I'm not following the right format.
