From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: 2.9 -> 2.10; wpa_supplicant: 2.9 -> 2.10
Date: Mon, 07 Feb 2022 17:39:56 +0000
Message-ID: <155266.c1031737661@nixpkgs.nixlore.dev>
In-Reply-To: <155266@nixpkgs.nixlore.dev>
References: <155266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155266#issuecomment-1031737661
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the problem is that my list of networks (`wpa_cli list_networks`) looks like

```
0   mutable0
1   mutable1
2   mutable2
...
0   immutable0
1   immutable1
```

(I am using `networking.wireless.allowAuxiliaryImperativeNetworks`)

and the logic in that commit assumes that the IDs are strictly increasing, otherwise it might get stuck in an infinite loop.

~The fact that the immutable network IDs start again from 0 is probably a bug in our `0001-Implement-read-only-mode-for-ssids.patch`, cc @Ma27~ EDIT: never mind, it's because `-c` and `-I` both result in a call to `wpa_config_read`, which starts numbering at 0. Definitely an upstream bug.

Fixing this could be as simple as declaring the `id` and `cred_id` variables in `wpa_config_read` as `static`.
