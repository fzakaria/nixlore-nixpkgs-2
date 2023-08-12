From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Sat, 12 Aug 2023 01:41:33 +0000
Message-ID: <247377.c1675604268@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1675604268
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twitchyliquid64 Alright, it's not exactly the same issue as before, but since it's related, I'm going to reopen this issue. (Sorry for the trouble.) 

> Alright, enabling `networking.resolvconf` fixed the issue

I forgot the reason why I originally disabled resolvconf was because when it was enabled, it would completely ignore my nameserver configuration in `networking.nameservers`. After some investigation, I found that in resolvconf.conf there's a configuration parameter `name_servers` which isn't modified by `networking.nameservers`. After trying the following configuration
```NIX
networking = {
  networkmanager.enable = true;
  resolvconf.extraConfig = "name_servers=\"9.9.9.9 1.1.1.1\"";
};
```
I managed to get my desired DNS working without any problem! However, somehow this configuration of explicitly defining `name_servers` breaks MagicDNS, and even stranger, the health check `dns` and `dns-os` fails are not present in `tailscale status`. I have all of my devices under the same user and have checked both the hostname and fully qualified domain for devices and both cannot resolve. I've of course tried rebooting multiple times and the issue still persists.

Any ideas what's going on? Not sure if I'm doing something dumb here, but perhaps I should open a new issue. The entire `resolvconf` (which is enabled by default) not playing nice with explicitly defined nameservers unless using `extraConfig` rather than `networking.nameservers` seems odd as well, and might be an oversight.
