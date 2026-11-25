From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 25 Nov 2026 21:11:35 +0000
Message-ID: <113317.c7174736315@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-7174736315
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- In a local 1.2.0 build, the first-run `Permission denied` is fixed by making the copied assets writable after both `cp_r` calls (`Main.rb` and `ActivitiesDB.rb`), e.g. `FileUtils.chmod_R('u+w', dst_dir)` via `gemConfig.postrunner` with `dontBuild = false`; two consecutive `list` runs then work.
- The existing bundlerApp approach builds 1.2.0 with a regenerated lockfile (bindata 2.4.15), which gives a route forward while fit4ruby#40 is still open.
