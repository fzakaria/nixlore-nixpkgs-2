From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Mon, 11 Sep 2023 06:43:48 +0000
Message-ID: <251995.c1713263047@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1713263047
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By not mounting the `/proc` directory into `proot` I was able to make the build pass. I'm not sure what the effects are of not having `proc`.

https://github.com/considerate/nixpkgs/commit/bc127c8128d5dd1a619cdc19edfcf457ff6e39cb

https://github.com/considerate/nix-docker-reprod/actions/runs/6142870291/job/16665296690

I'll run the docker-tools tests to see if this breaks anything and if not, add a PR.
