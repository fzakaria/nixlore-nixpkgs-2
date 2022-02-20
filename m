From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: use unique IDs for networks and credentials
Date: Sun, 20 Feb 2022 10:21:14 +0000
Message-ID: <158505.c1046206110@nixpkgs.nixlore.dev>
In-Reply-To: <158505@nixpkgs.nixlore.dev>
References: <158505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158505#issuecomment-1046206110
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems to be caused by networking.wireless.fallbackToWPA2. 

Yes, that's it: that option generates multiple `network` blocks for the same network, so the networks will appear duplicated.

I took a look at the commit @ncfavier mentioned and I think I see the problem.
I'm not very keen on patching software before upstream accepts it, but this seem critical and the fix simple enough.
