From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update glibcLocales more often?
Date: Wed, 23 Nov 2022 15:33:03 +0000
Message-ID: <202548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202548
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Background

With every new Unicode release, the glibc locales have to be updated upstream to include the new character information (e.g. for Unicode 15: https://sourceware.org/git/?p=glibc.git;a=commit;h=7fe6734d28feb18acb3c50b13a5f5a52f66d39cf). Some ncurses programs rely on this information to display characters properly (see e.g. https://github.com/weechat/weechat/issues/79).

It would be nice to be able to use the new locale data version as soon as it's available, but currently `glibcLocales` and `glibc` share the same source so this is tied to updating `glibc`, which may take a while (the [current PR](https://github.com/NixOS/nixpkgs/pull/188492) is still a draft, and updates to a version that still does not include the mentioned commit).

### Questions

Would it make sense to detach the source of `glibcLocales` from `glibc`, allowing us to update it more often? Could problems arise from it being out of sync with `glibc`?

I'm a bit confused by the `glibc` derivation: ~why do we use master instead of sticking to the latest release~ (found the [answer](https://sourceware.org/glibc/wiki/Release) to this one)? Why do we ship the diff from latest release to master in nixpkgs? Is there really no simple way to fetch a given revision from git without running into bootstrapping issues?

cc @vcunat @trofi @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202548
