From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Mon, 16 Nov 2020 22:04:37 +0000
Message-ID: <96593.c728356543@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593#issuecomment-728356543
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have learned enough about VPCs to do the test I wanted. I built a nixos AMI with the changes in this PR, booted that AMI into a private subnet. The fetch of `http://169.254.169.254/meta-data/public-ipv4` 404s, and doesn't create `/etc/ec2-metadata/public-ipv4`. Which seems fine.

Other things from the metadata fetcher work (e.g., I can SSH in with the keypair I tell AWS to use).

Given that the openstack side of things is impossible to test (see above), I'm now calling this ready-to-merge. What else do I need to do?
