From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: enable option
Date: Tue, 16 Feb 2021 19:09:55 +0000
Message-ID: <112332.c780056032@nixpkgs.nixlore.dev>
In-Reply-To: <112332@nixpkgs.nixlore.dev>
References: <112332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112332#issuecomment-780056032
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approve!

Regarding the "usefulness of the script": It's actually the only way to provision your instance at boot without building a custom AMI. I would very much like to avoid building my own AMI if possible. 

The script is essential for spot instances (which I'm using) and fleets where you have to rely on boot-time provisioning.

The way to avoid running the script on every reboot is to disable the amazon-init service with the option I introduced in this PR (that's why this option is so useful).

I'll definitely  take a look at deploy-rs.

For the next step though I'm thinking of adding a minimal change to the existing script to support `nix-shell` scripts. I think this will be most useful, NixOS-idiomatic, and the simplest change to review.
