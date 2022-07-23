From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Sat, 23 Jul 2022 18:18:15 +0000
Message-ID: <176303.c1193167261@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1193167261
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue I noticed, two of the built-in plugins calculator and file search are not working due to missing packages `fd` and `libqalculate`, is it a good idea to include these as optional inputs?

I had left `fd` and `libqalculate` out and figured people could them to their PATH if they used those plugins. I'm not opposed to adding these to the closure if that's preferred though.

There is also https://github.com/pop-os/launcher/blob/master/plugins/src/terminal/mod.rs#L127 which assumes either `/usr/bin/x-terminal-emulator` or `/usr/bin/gnome-terminal` exists. These are absolute paths so I'm not sure what the best approach is here.
