From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 20:18:13 +0000
Message-ID: <104193.c730613152@nixpkgs.nixlore.dev>
In-Reply-To: <104193@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#issuecomment-730613152
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need the public IPv4 address from IMDS

I wonder why it needs to be part of the very early boot process, and not fetched as part of a service pre-start or something? We could add it, but I fear growing what is already a fairly gnarly script in a gnarly and unfortunate location.

> Also, the metadata dir should probably cleared on each boot, because otherwise it can become outdated w.r.t actions people can take in the management console.

This sounds like a good idea, but I'm a bit unsure about backporting to stable. It would be a pretty big change in behavior, potentially breaking workflows. Maybe an additional PR which only hits master, plus release notes. What do you think?

> I constructed the PUT request using busybox nc, so I don't pull additional packages into initramfs

I think the HTTP protocol is complicated enough to deserve using curl, and that implementing it with `nc` to save a few bytes is just going to cause pain for users / admins later on, and that it is well worth the extra ~20M it adds to the initrd. Even if it isn't so preferable to be doing this in the first place.

> the fetcher is parameterised so the EC2/openstack common parts have been DRYed up

Since they are different APIs with different implementations, I don't like the idea of trying to make it "dry" -- they're doing different things with APIs that look similar but evolve differently. I thought it made sense to split out the two, creating a less dynamic script, as opposed to a highly parameterized script in stage-1. I'd rather a bit of duplication here, as opposed to risking subtle bugs from dryness.

> Sidenote: I must confess that I'm a little frustrated by what feels like a process failure here: I'd been trying to get help testing my PR for months, and there's so much to do on NixOS that duplicating work isn't great. But at the end of the day, progress is excellent and I'm glad to see this about to land.

Yes. I agree with you.
