From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 19:34:16 +0000
Message-ID: <146784.c974700781@nixpkgs.nixlore.dev>
In-Reply-To: <146784@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#issuecomment-974700781
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lets set , crashreporterSupport ? false to , crashreporterSupport ? !privacySupport

`crashreporter` is not quite related to what's done in this PR, and I'd think it's not useful currently. Since generated crash report still doesn't have symbols even after this PR. They require building a custom symbol pack with a custom tool `dump_syms` and uploading it to mozilla symbol server with an account. See [Mozilla docs](https://firefox-source-docs.mozilla.org/crash-reporting/uploading_symbol.html#uploading-symbols-to-mozilla-s-symbol-server). This process is usually done by distribution, like [uploading in Arch's PKGBUILD](https://github.com/archlinux/svntogit-packages/blob/05508c68eb851b292f07b344a19d8b104b8b0cac/trunk/PKGBUILD#L215). But of course Hydra cannot and should not do this.

If you want to package `dump_syms` and the symbol package, or have better approach, please create a separated issue or PR.
