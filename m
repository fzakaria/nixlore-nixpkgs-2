From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailctl: init at 0.8.8
Date: Fri, 09 Jun 2023 09:46:24 +0000
Message-ID: <233295.c1584290383@nixpkgs.nixlore.dev>
In-Reply-To: <233295@nixpkgs.nixlore.dev>
References: <233295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233295#issuecomment-1584290383
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out what was wrong: I had initially built the package with the GitHub repository as the source, and later switched it to point to the sr.ht repo, but the hash is the same, and there was already something in my Nix store with that hash, so I never ran into the 404 error.  The reason for the 404 is that the username on the sr.ht repo is different.  I have fixed it and tested by setting the hash argument on the fetcher to the fake hash, to force a fetch.  Try now.
