From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 09:52:40 +0000
Message-ID: <160437.c1042764316@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042764316
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like Mozc doesn't load when I start Fcitx using anything but fcitx5 (and fcitx5-config-qt?). So, using fcitx5-configtool before Fcitx has started, and clicking on this prompt would cause the issue I described above:

You can run `cat $(which fcitx5)` and `cat $(which fcitx5-configtool)`. It is the reason why addons cannot be found if fcitx5 is started by `fcitx5-configtool`. `fcitx5-configtool` executes qt or gtk config binary without the addons' wrapper. In these executors, they run the original fcitx5 (absolute path determined during build) instead of the one in PATH. The fcitx5 in PATH is a wrapper involving `FCITX_ADDON_DIR` which pass the external addons dir to fcitx5. Any other methods such as systemd services uses the wrapper to start fcitx5 but fcitx5-configtool not.

If you want to make fcitx5-configtool working as your proposal, you can wrap other scripts like fcitx5 in fcitx5-with-addons. PR is welcome.
