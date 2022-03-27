From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 27 Mar 2022 04:34:37 +0000
Message-ID: <158025.c1079837215@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1079837215
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't read this thread closely but I suspect this has to do with how we're importing the environment. Since either in the default config and/or the HM module, we use `systemctl --user import-environment` instead of `dbus-update-activation-environment --systemd`. I have this and a bunch of other little cleanups queued up.

(Also, one would want to ensure that they either the nixos program option, or that if they use the HM module directly, they somehow also enable the pam wrapper for swaylock so it can properly do its job).
