From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 15:58:17 +0000
Message-ID: <222904.c1483040891@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483040891
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> default directories as per xdg-dirs spec are ignored

I doubt that it is the case. Most likely, `xdg-user-dirs-update` already wrote to `~/.config/user-dirs.dirs` so further changes to the defaults will be ignored, as expected by xdg-user-dirs.

> I am sure that eval statement actually writes out the directories.

No, it just looks up the directory in the user config and prints it out. The desktop is special cased just to print a different default value when not found in the config.
