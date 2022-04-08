From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python sysconfig gets confused with various pythons on shell, breaking some installs
Date: Fri, 08 Apr 2022 07:46:10 +0000
Message-ID: <167695.c1092554726@nixpkgs.nixlore.dev>
In-Reply-To: <167695@nixpkgs.nixlore.dev>
References: <167695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167695#issuecomment-1092554726
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found a workaround:

    nix-shell -p python38 -p pre-commit -p python38

By setting `python38` first, it sets the desired `python` binary. By setting it last, it sets the desired environment.

I feel like this will fail at some point, but for now it seems to work. I still wonder why python3.9 appeared in the shell. 🤔
