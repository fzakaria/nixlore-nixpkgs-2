From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Sat, 29 Aug 2020 11:19:40 +0000
Message-ID: <96593.c683276689@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593#issuecomment-683276689
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things that need to happen:

- [x] https://docs.openstack.org/nova/ussuri/user/metadata.html#metadata-ec2-format The openstack module uses the metadata fetcher. We can back up to version 2009-04-04 of IMDS and probably remain compatible.
- [x] ~~We need to see how openstack reacts to the fetcher trying to get an IMDSv2 token. Hopefully it just ignores the PUT. I'll need someone who has access to an openstack setup to help me test.~~ EDIT: Let's just make the "get a V2 token" optional instead.
