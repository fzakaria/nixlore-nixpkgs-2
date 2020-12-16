From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: config not working probably
Date: Wed, 16 Dec 2020 23:13:29 +0000
Message-ID: <107072.c747097044@nixpkgs.nixlore.dev>
In-Reply-To: <107072@nixpkgs.nixlore.dev>
References: <107072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107072#issuecomment-747097044
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues you are experiencing are because of [changes](https://codeberg.org/dnkl/foot/releases/tag/1.5.0) between foot 1.4.x (which you are using) and foot 1.5.x (which is available on nixos-unstable).

More specifically:

* 1.5.0 introduced the new location for the config file `$XDG_CONFIG_HOME/foot/foot.ini`
* 1.5.0 added the new `scrollback` config section which replaced the old `scrollback`  setting name

I think you have two options:

* Update to `nixos-unstable` or pull only foot from unstable
* Adjust your config to foot 1.4.x: Remove the `scrollback` section and move `scrollback.lines` to `scrollback`

`foot` is changing relatively quickly, so the upstream documentation may differ substantially from the package in the stable version of NixOS. Try referring to the man pages shipped with the package.

Let me know if you have any problems fixing your configuration :)
