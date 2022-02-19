From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 07:46:49 +0000
Message-ID: <160682.c1045956598@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045956598
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this issue that rime cannot work without custom config, fcitx5 and fcitx5-rime:
- [X] fcitx5 5.0.9 with fcitx5-rime 5.0.7 and librime 1.7.3. NixOS 21.11
- [ ] fcitx5 5.0.9 with fcitx5-rime 5.0.7 and librime 1.7.3. master branch. It shows error, but the error file doesn't exist.

<del>
I don't know what happened..

Luckly, the issue only exists when using fcitx5-rime without any config. Few people use in such way, so it is not a big deal.

</del>

Edit:

I found the reason. For [archlinux librime package](https://github.com/archlinux/svntogit-community/tree/packages/librime/trunk), `librime-data` from rime/rime-prelude is included which is not in the original librime. In other words, it includes a third party data in the librime package.

In NixOS 21.11, brise is the one of dependencies for librime. But it is deprecated so I remove it in a pr. And now, in the master branch, no builtin schema installed for librime.

librime contains several minimal data for tools (rime_deployer and etc). But these files are not installed by cmake in the librime source. These tools such as `rime_deployer` seems not to read these special files.
**The original building process of librime doesn't release with any schemas.**

IMO, this is a feature. There is no builtin schema for librime and you should install them by yourself. I firmly oppose adding some third party schema into librime as default.
