From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 03:12:15 +0000
Message-ID: <160682.c1045638403@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045638403
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I keep my rime config (`~/.local/share/fcitx5/rime/...`), no error or warn is produced.

If I remove my fcitx5 config (`~/.local/share/fcitx5`), the warning is shown.And it is a warning instead of an error. But fcitx5-rime can work with some default config from librime. Now, if you restart fcitx5, *no more* warning is shown because `~/.local/share/fcitx5/rime/build` is generated in the previous fcitx5 process. This warning  only exists when the config file doesn't exist and it will generate one with the default config. 

IMO, It is not a bug.

Tested version: master branch.

Edit:
I notice that your fcitx5-rime cannot work with this warning. As I talked above, the default config will be built and work correctly on my machine if `~/.local/share/fcitx5` doesn't exist. Could you print more infomation? For example, check `~/.local/share/fcitx5/rime/...` or start fcitx5 by `fcitx5 --verbose ...`
