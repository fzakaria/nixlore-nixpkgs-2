From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Fri, 18 Feb 2022 19:28:06 +0000
Message-ID: <160521.c1045061491@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1045061491
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is, if every one of the thousand or so packages that make up a typical linux installation had the same policy, it would make running a stable linux distribution impossible. To an extent, you can see what that would be like by looking at the unstable/master branch - things break all the time, and it's not advisable to run a production system on.

Backporting patches without upstream's explicit blessing is a sad (?) fact of life, and I guarantee your favourite linux distribution has applied numerous such patches to underlying packages to provide you with the stable base you rely on. That ubuntu or debian nginx box you had to quickly spin up to serve some auxiliary boring need the other day? Look closely... patches! https://sources.debian.org/patches/nginx/1.18.0-6.1/

That said, patching is not done blindly and we generally try to make sure we understand the changes made by the patch and that the change is still a valid fix when applied to the older source. Particularly, this is why we really like to have the tests enabled for as many packages as possible *(hint hint package maintainers hint hint)* to give us extra confidence in any changes we have to make.

In this **specific** circumstance, 2.6.0 -> 2.7.2 isn't a _huge_ jump, so it is arguable that we could just bump here. But we tend to reserve that for situations where the change is complicated or hard to identify or it's a small patchlevel version upgrade.
