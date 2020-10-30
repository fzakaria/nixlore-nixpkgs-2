From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 20.09 will not work on the current gen of Dell XPS 13 (kernel regression)
Date: Fri, 30 Oct 2020 22:16:39 +0000
Message-ID: <102190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102190
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m sorry, maybe I should have raised this issue _before_ the release (🙂), but there was a regression introduced in Linux 5.4, which breaks firmware loading on Intel Killer(R) Wi-Fi 6 AX1650i. It was fixed in 5.6. [Ubuntu issue](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1865962) – they backported the fix into their 5.4 kernel.

I don’t think there is a list of devices that NixOS is supposed to work on, but, I imagine, if there was one, Dell XPS 13 would definitely get on it, being one of the few officially-Linux laptops. Anyway, I don’t know what would be the best fix here, as backporting kernel patches is not a lot of fun, and I don’t know what the policy regarding bumping `kernelPackages` is.

I tried to throw in a bunch of keywords into this description, so that if someone googles for this, they find this issue. I also noticed that there is a `minimal-new-kernel` ISO, that would greatly help in getting NixOS initially installed on this laptop, but I couldn’t find it on Hydra, so it would be great if someone could post a link here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102190
