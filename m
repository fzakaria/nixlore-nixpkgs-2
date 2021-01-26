From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails to restart on i686
Date: Tue, 26 Jan 2021 08:00:24 +0000
Message-ID: <110736.c767371347@nixpkgs.nixlore.dev>
In-Reply-To: <110736@nixpkgs.nixlore.dev>
References: <110736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110736#issuecomment-767371347
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is you haven't specified either `wireless.userControlled.enable = true` or at least one network in `wireless.networks`. If left completely empty no configuration is generated and the module assumes you intend to edit `/etc/wpa_supplicant.conf` manually.
