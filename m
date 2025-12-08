From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Mon, 08 Dec 2025 21:22:37 +0000
Message-ID: <126748.c3629059655@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3629059655
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msyds This is correct. It also applies to `fcitx5-table-extra`. I think those are all the table-based input methods. But to make sure, the way to check it is to inspect the IME's `.conf` file. If it contains `Addon=table` in the `[InputMethod]` section or a section named `[Table]` with lots of options, it does depend on the Table addon as mentioned.

Although it is more of an upstream issue, I wonder if it would be possible to graft out a minimal package for just the table engine, removing all the Pinyin addons for cloud and translation functionality (which feel extremely intrusive, having them one keypress away for all your keyboard input).

The actual [Addon definition](https://github.com/fcitx/fcitx5-chinese-addons/blob/master/im/table/table.conf.in.in) does list `punctuation` and `pinyinhelper` as dependencies so it does seem to be somewhat coupled to Pinyin input. Though the only reason that  `cloudpinyin` and `chttrans` are pulled in are because of the separate `Pinyin` engine in the same repo, which lists them as _optional_ dependencies.

I skimmed through the CMake files and conveniently there are flags called `ENABLE_OPENCC` and `ENABLE_CLOUDPINYIN` for controlling these.
