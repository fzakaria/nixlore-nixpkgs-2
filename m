From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Wed, 09 Nov 2022 17:17:12 +0000
Message-ID: <193783.c1309083245@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#issuecomment-1309083245
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you do me a favor and send the output of
> 
> ```
> vendor_id	: GenuineIntel
> cpu family	: 6
> model		: 58 (3a)
> ```
> 
> Not sure if this is the expected response.

Thank you! I wanted to check what model cpu you have. (arangodb is configured to build for haswell by default - which is model `3f`). `3a` (what you have) is ivy-bridge. I had some debate internally about what architecture to default to. It is just not possible to compile arangodb reproducibly without specifying the cpu architecture up front. I wonder if the default architecture should be changed.

Note: on haswell the other two packages that failed for you do succeed.

Edit: Since this is a client library, the architecture issue probably does not matter (the python driver would talk over the network to arangodb). It would be nice to disable the tests conditionally because of the lack of arangodb portability.
