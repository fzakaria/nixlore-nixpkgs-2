From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 02 Jul 2024 19:26:32 +0000
Message-ID: <244803.c2204163535@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-2204163535
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now opened the PR for the package and module here: https://github.com/NixOS/nixpkgs/pull/324127

Differences to the version in my repo:
- Updated the version to v1.107.1 released a few minutes ago
- The cli executable is just called `immich` as that is what the immich docs use
- All configuration options in the module have documentation now
- The postgres config by default uses the unix socket now, meaning that `services.immich.enable = true` is enough to get a working service.
- I've added a nixos test that creates an admin user, creates an API key for that admin user and then uses the immich-cli to get the server-info (so that both server and cli get tested)
