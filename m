From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Thu, 04 Mar 2021 10:08:22 +0000
Message-ID: <106494.c790496544@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-790496544
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acarrico,

> Thanks, I haven't tried this method to make a systemd service before. Is there a way to restrict this to just xfce4 sessions?

I don't think there's a streamlined way to do this, as `graphical-session.target` is used for all different session types. 

Maybe you could change `ExecStart` to only run `xfce4-notifyd` when the environment variable `DESKTOP_SESSION` contain `xfce`.
