From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Sat, 15 Jul 2023 18:01:31 +0000
Message-ID: <237942.c1636845072@nixpkgs.nixlore.dev>
In-Reply-To: <237942@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#issuecomment-1636845072
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No no @Janik-Haag, please keep the module.

No, I also suggested removing the module, since it basically just creates a shortcut to express two lines in one. See my earlier comment.

If each package with udev rules gets its own module, we would have a lot of modules. Just to name a few: ddcutil, sparrow, mixxx, roomeqwizard, limesuite, uhd.
This would bloat nixos eval a lot, and in our current state each new nixos module increases the eval time of all nixos systems, no matter if they use the module or not.

> And wireshark basically does the same.

No, the wireshark module creates an suid wrapper.
But `adb` would be an example of a module that does exactly this.

But then also these udev rules are not really specific to rwedid. Maybe this specific udev rule should be included unconditionally on all nixos systems, so that users can easily get access to i2c devices by joining a group?
