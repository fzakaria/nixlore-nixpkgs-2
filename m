From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 2.8.1 -> 3.0.0
Date: Tue, 09 Mar 2021 17:23:33 +0000
Message-ID: <98959.c794193145@nixpkgs.nixlore.dev>
In-Reply-To: <98959@nixpkgs.nixlore.dev>
References: <98959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98959#issuecomment-794193145
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR didn't work because you didn't specify a valid hash in `vendorSha256`.

I'm guessing this used to work before because go-task used to bundle its dependencies in the source tarball.
But since recent go-task releases don't bundle the dependencies anymore, Nix has to download the dependencies separately and verify that the hash is correct.

See #115578 for a PR updating to the latest release.
