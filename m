From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sun, 15 Aug 2021 21:27:43 +0000
Message-ID: <130857.c899112118@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#issuecomment-899112118
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I had been running with CLI. I didn't realize how this package was connected to the module. I went with the neo4j package over the service because I wanted to have it as a dependency in a flake and I can't find anything on how to go about that. I'm also running neo4j on my computer rather than a remote server so I would rather start and stop it as needed than have it started on log in. (I need to understand services a little better so I'll figure that out later.)

As far as upgrading to 4 goes, I saw that comment and think they are refering to the migration process rather than the installation. Neo4j 4 doesn't gurentee that it will work with a db made with version 3, but it should be simple enough to recreate the db with version 4 so I don't know what the non-trivial parts mentioned were. Looks like there are a few changes to the conf files but nothing significant as far as I can tell.

Testing a module looks more involved than testing a package from a different branch of nixpkgs where I can run `nix run /path/to/repo#neo4j` or similar. I don't think I'm going to have time to ensure this works until next week or so. In the meantime we can hold off merging this or I can revert to version 3.
