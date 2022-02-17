From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 09:42:51 +0000
Message-ID: <160437.c1042755001@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042755001
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>How do you start your fcitx5?

I've been using `fcitx5-remote` because... well, I didn't know what to do. Should've used `fcitx5` in hindsight

---

I rebooted my system to make sure that's not the issue, and I think I finally have a better understanding of what's going on.

```sh-session
$ realpath $(which fcitx5)
/nix/store/24p7w05im9zfa29c4vl4rsmm38xb3pxs-fcitx5-with-addons-5.0.14/bin/fcitx5

$ realpath $(which fcitx5-remote)
/nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/bin/fcitx5-remote

$ realpath $(which fcitx5-configtool)
/nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/bin/fcitx5-configtool

$ realpath $(which fcitx5-diagnose)
/nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/bin/fcitx5-diagnose

$ realpath $(which fcitx5-config-qt)
/nix/store/7ar2w3i2w6bba5ndq5hndd2d7q89vsjb-fcitx5-configtool-5.0.11/bin/fcitx5-config-qt
```

It seems like the one with addons isn't called when I start Fcitx using anything but `fcitx5` ~~(and `fcitx5-config-qt`?)~~. So, using `fcitx5-configtool` before Fcitx has started, and clicking on this prompt would cause the issue I described above:

![image](https://user-images.githubusercontent.com/74805176/154448383-7bb97597-3bb2-4669-8c07-b9f8d01e77d8.png)

---

I think it's somewhat plausible that a person might attempt to run `fcitx5-configtool` when `fcitx5` isn't running, click that button without knowing the consequences, and get burned.
