From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add postSessionCommands
Date: Wed, 09 Jun 2021 10:41:19 +0000
Message-ID: <126313.c857587908@nixpkgs.nixlore.dev>
In-Reply-To: <126313@nixpkgs.nixlore.dev>
References: <126313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126313#issuecomment-857587908
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not really convinced (yet) that this is a good idea. Dropping `exec` should be fine but probably looks a bit strange in the process list (not a big deal but I'd prefer it if the wrapper process wouldn't stick around - then again the X11 wrapper also stays around, IIRC).

Anyway, what I'm missing are the use-cases for this. `extraSessionCommands` is already an optional helper but at least that one can be quite useful for environment variables, systemd logging, etc. The main example that you've provided is `systemctl --user stop graphical-session.target` but I'm not sure if that's ideal. Users should likely run that command before Sway exits (otherwise most of the user units that depend on that target have likely already crashed due to loosing access to the Wayland socket) and additionally `postSessionCommands` could cause unexpected issues when running multiple Sway instances (though this e.g. affects `extraSessionCommands` as well (although to a more limited extend, IMO) and is up to the users).

Possible alternatives are `.bash_profile` (etc.) and overriding the exit shortcut (the latter would also make it possible to run commands before exiting Sway).

I'd like to get some additional opinions on this.
