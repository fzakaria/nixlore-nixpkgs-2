From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 20 Dec 2023 17:20:31 +0000
Message-ID: <169143.c1864855055@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1864855055
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also notice that this behavior when I switched to greedt.
A generic session wrapper seems like a good idea to me.
Perhaps for all session providers registered via `providedSessions`.

I see the sway package makes an attempt to solve it. It adds an exec command to start the `sway-session.target` that `BindsTo=graphical-session.target`

 `sway-session.target` gets activated and with it `graphical-session.target`. But what never happens is to stop the session.
 
 I thought about implementing something like this in the sway wrapper. https://github.com/alebastr/sway-systemd/blob/main/src/session.sh#L124
 But that is in the end quite sway specific.
 
 GDM and Xsession do a much better job at this unfortunately. We regressed hard here.
GDM even (somehow) supports multiple sessions at the same time.

I wrote a bit more in https://discourse.nixos.org/t/systemd-how-to-properly-terminate-a-grapcal-sesion/36600/
