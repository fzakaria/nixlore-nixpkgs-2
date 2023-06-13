From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 12:16:53 +0000
Message-ID: <237544.c1589189039@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589189039
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I am against adding `requires` dependencies at all. They implicitly place hidden dependency on often critical services without the knowledge of the user. They severely degrade the robustness of the whole system since services won’t start if the required one fails.

If I stop PostgreSQL by hand, then I want it to be stopped. With required dependencies hidden somewhere it will randomly be started again if another service gets started by a restart config, timers or socket activation. This is especially horrible if you stopped the database for critical stuff like version updates, backup/restores or for security reasons and it gets randomly started without your knowledge just in between your maintenance task. It further makes `systemctl start/stop` not behave like it should/is expected to work and it does that without any prior notification of the user. It will further teardown services that require on it, which is also not a good idea either.

Placing these kinds of dependencies between otherwise independent services is generally a very bad idea. In case someone really wants this, they can do so by adding `systemd.services.gitea.requires = [ "postgresql.service" ]` to their config. I however don’t think that it every is a good a idea to do this for the user as it degrades the robustness of the system and changes how the system works in unexpected ways.

This is also the reason why no other NixOS service does this. `requires` (and also `wants`) is only used in cases where a setup or init script is started that solely belongs to this service. When I first discovered the feature I thought it was a good idea to use it vigorously, but after getting burned many many times I can only discourage using it for anything else than noted above.

If you really want this feature, than it is best to add a `wants` dependency for yourself like mentioned above. This deals with parts of the fallout that `requires` can cause but still is not a good idea for nixpkgs.

Using the loose `after` dependency combined `wantedBy` to automatically start it with the system (just like every NixOS service does it) is the right way of doing it. If for any reason postgresql got stopped, then it should stay that way. This way the system will behave like intended. If I don’t touch it everything works like expected and if I imperatively make live changes it does what I want it to do and nothing else.
