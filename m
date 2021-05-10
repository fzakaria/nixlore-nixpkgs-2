From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 10 May 2021 07:30:34 +0000
Message-ID: <106465.c836296898@nixpkgs.nixlore.dev>
In-Reply-To: <106465@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#issuecomment-836296898
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tricktron pointed out that this contains a similar fix I had in #121917.

I tested this out on my system where I have `networking.networkmanager.dns = "systemd-resolved"` and I get:

```
resolvconf is disabled on this system but was used anyway:
/nix/store/scljd48zia50w4fmbr81ks23qfgmzn6f-openresolv-3.12.0/sbin/.resolvconf-wrapped -a tun0
```

with the result that my nameservers did not get updated.

A newer version of vpnc-scripts from the Git repo contains a check for `resolvectl` along with a check for whether systemd-resolved is being used. Perhaps adding a substitution of `--replace "/usr/bin/resolvectl" "${systemd}/bin/resolvectl"` in vpnc-scripts would make sure this works with both resolvconf and systemd?
