From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 14:48:43 +0000
Message-ID: <207262.c1362928180@nixpkgs.nixlore.dev>
In-Reply-To: <207262@nixpkgs.nixlore.dev>
References: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262#issuecomment-1362928180
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry about that!

I guess we can either point `SANE_CONFIG_DIR` to somewhere else but `/etc/sane.d`, or figure out how to override airscan.conf using `hardware.sane.configDir` instead of `environment.etc.*`?

As to why your config is ignored, does perhaps `environment.etc.<name>.text` get ignored when `environment.etc.<name>.source` is set? If so, that should probably be fixed.
