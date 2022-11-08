From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: updates could be handled better
Date: Tue, 08 Nov 2022 16:50:57 +0000
Message-ID: <200221.c1307521529@nixpkgs.nixlore.dev>
In-Reply-To: <200221@nixpkgs.nixlore.dev>
References: <200221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200221#issuecomment-1307521529
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this more, one way to implement this might be to replace the current `mastodon-init-db.service` with an umbrella `mastodon.service`. Then, the other three services could be set to `BindsTo` and `After` `mastodon.service` so that they aren't newly started with an unmigrated database. For the proper behavior on updates, the three individual services could have `restartIfChanged` set to false, `mastodon.service` could have `reloadTriggers` set, and its reload script could orchestrate the update (run pre-deployment migrations, restart `mastodon-sidekiq` and `mastodon-streaming`, reload `mastodon-web`, and finally run post-deployment migrations).
