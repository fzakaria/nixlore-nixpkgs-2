From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Sun, 26 Feb 2023 17:58:15 +0000
Message-ID: <218365.c1445420652@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1445420652
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even if we discount bumping stateVersion as something anyone would ever do (which at this point is a reasonable assumption, but from personal experience: we did bump a stateVersion *once* to make a module not break. can no longer find why though ...) there is still the point that we probably should not assign *new* static [ug]ids if it can be avoided. rather than adding new static gids to match the uids we'd argue that all static systemd ids that aren't absolutely necessary should be removed, but that's up to the systemd team.

we are running out of static ids and reusing any that have previously been assigned is rather fraught.
