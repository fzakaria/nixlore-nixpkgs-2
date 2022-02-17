From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 08:33:39 +0000
Message-ID: <160437.c1042695224@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042695224
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a wrapper under fcitx5-with-addons which set environment variable `FCITX_ADDON_DIRS` to the external addons dir.

And the fcitx5-diagnose is a simple bash script which is not set such variable and doesn't check that environment variable so this dir is not printed by it.

If you want to ensure whether an addon is loaded, please check the output of fcitx5 (stdout, systemd log or others)

P.S. Addons such as rime and chinese-extra-addons can work in the master branch which is tested in prs. Mozc should be the same.

I suggest you rebuild your nixos again and then, restart fcitx5 daemon (`systemctl restart --user fcitx5-daemon`. `systemctl reload` may also be needed.) if you use the default service or do things like this.

If you use `fcitx5 -r` to open a new fcitx5 service, you should make sure that fcitx5 is not the old one by `realpath $(which fcitx5)`
