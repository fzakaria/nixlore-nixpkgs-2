From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 06 Mar 2022 12:27:36 +0000
Message-ID: <160972.r901069355@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#pullrequestreview-901069355
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Ping...

Sorry about the delay and thanks for re-pinging me. I do sometimes unfortunately loose track of PRs due to lack of time.

Everything LGTM now and I like that `${if !dbusSupport then "" else "${dbus}/bin/dbus-run-session"}` approach. And a very beautiful commit message! :) (I just hope it didn't sound like I wanted that much text but it's definitely nice.)

> They are top-level parameters that you can set in ~/.config/nixpkgs/config.nix -- this is where I set them. That's why it's important to use the same name dbusSupport across packages, rather than some packages calling it enableDbus or useDbus or something else.

My bad, thanks for clarifying. I didn't knew that this works now. IIRC this trick only used to work with `config.*` attributes (e.g., `config.pulseaudio`) so it looks like the PRs to improve that made it through (although our overriding system still isn't ideal - there was e.g. the idea to extend the Nix language to better support configurations: https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d).

Anyway, the commit message makes sense then :)

> I don't think my personal computing setup belongs in the commit message, but since you asked:

Sorry, I mainly wanted one brief example in the commit message as not everyone might get why we need this change. Thanks for sharing your cool setup though! I found that very interesting :) And thanks for upstreaming your patches.

I'll give it a quick test and will squash and merge.
(Edit: Not quite sure if we should also propagate `dbusSupport` through via `sway-unwrapped.override { inherit isNixOS enableXWayland; };` but we could always re-visit that later if necessary/useful and it should be good to go for now. Another nit would be `trayEnabled ? systemdSupport && dbusSupport`.)

Reviewed-by: primeos <primeos@users.noreply.github.com>
