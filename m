From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 08:47:38 +0000
Message-ID: <160437.c1042706345@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042706345
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, okay. I just assumed the `fcitx5-diagnose` was doing it's job.

Using the default service by `systemctl <command> --user` works, yes. I wasn't aware of this and manually started the process with `fcitx5-remote`, and in that case, `mozc` doesn't seem to be loaded.

For starting it manually, it seems like starting Fcitx with `fcitx5 --enable mozc` seems to make `mozc` available.

I made sure I did `pkill fcitx5` every time I started a new Fcitx instance to test for behavior.

Edit:
---

So, clearly, my original understanding of the "bug" was wrong. Now my question is, is it intended behavior for Mozc (and presumably other addons) to not be loaded when running it manually?

I find this annoying because if I'm understanding this right, if I ever accidentally start Fcitx manually, Mozc will be considered an invalid input method and thus would be deleted from my configs, and I would need to reconfigure it again.
