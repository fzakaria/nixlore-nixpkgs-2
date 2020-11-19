From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 20:29:17 +0000
Message-ID: <104193.c730619208@nixpkgs.nixlore.dev>
In-Reply-To: <104193@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#issuecomment-730619208
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response @grahamc .

> IPv4 from IMDS - does it need to happen here?

I have a service that needs to know its public IP address, and was setting it up as a NixOS module. So I want that file present on disk so that I can refer to it in `configuration.nix` aka instance user data, before the image boot script does `nixos-rebuild switch` as part of normal boot. If there is a better place to achieve what I want?

> Clear metadata on boot - is this actually a scary change?

Agree with your suggestion - this should happen later and go into release notes, so we don't blow up someone's cloud deployment by accident. I don't think that's that likely, but likelihood × severity = risk, and it's high enough that it's worth being cautious. I can do a separate PR for this.

> DRYing openstack/ec2 metadata fetchers

Openstack explicitly advertises their IMDS as [EC2-compatible](https://docs.openstack.org/nova/ussuri/user/metadata.html#metadata-ec2-format). Though I'm not sure whether they have a token service on their IMDS, and maybe we say that means they've failed in that goal? In any case, maybe add a comment to keep the two fetchers in "reasonable" sync?
