From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenStack metadata fetcher fails if no user-data is available
Date: Mon, 07 Jun 2021 22:31:32 +0000
Message-ID: <126127.c856305243@nixpkgs.nixlore.dev>
In-Reply-To: <126127@nixpkgs.nixlore.dev>
References: <126127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126127#issuecomment-856305243
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will not be able to get past step 2 of your reproduction instructions. When I was last hacking on the metadata stuff, I found it completely impossible to get a test instance of OpenStack on my machine, and couldn't find one to borrow despite asking on the PR-in-distress Discourse thread and several times in IRC. I am not sure whether EC2 is affected by this - all my testing has been by clicking through the console, which might send an empty string for userdata. It would be interesting to see if an `aws ec2 run-instances` call fails the same way, if the userdata is omitted.

Possible alternative workaround - set userdata to an empty string? It looks like `amazon-init` checks if the file has nonzero size:

https://github.com/NixOS/nixpkgs/blob/b514d01efd8d541952446085042258721ce4905f/nixos/modules/virtualisation/amazon-init.nix#L29

It also appears that the OpenStack image uses the `amazon-init` service to apply metadata/userdata, so if we fix the metadata fetchers for both EC2 and OpenStack, then things should work:

https://github.com/NixOS/nixpkgs/blob/b514d01efd8d541952446085042258721ce4905f/nixos/modules/virtualisation/openstack-config.nix#L46

Not sure if/when I'll get time to look at this, but if you get a PR up and @ me, I'll be able to review for whatever that's worth (I don't have merge rights). In any case, I cannot commit the time to testing the OpenStack side of things.
