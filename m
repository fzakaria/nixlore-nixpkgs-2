From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add network library with IPv4 conversion functions.
Date: Tue, 17 Oct 2023 02:54:42 +0000
Message-ID: <258250.c1765576132@nixpkgs.nixlore.dev>
In-Reply-To: <258250@nixpkgs.nixlore.dev>
References: <258250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258250#issuecomment-1765576132
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, this would be very handy!
> 
> I think it's a bit too big all together though, could you split this into smaller PRs? That would make incremental reviews and merges much easier.
> 
> Ideally we'd also have a design document like we have for the [path library](https://github.com/NixOS/nixpkgs/tree/master/lib/path#path-library) and the [fileset library](https://github.com/NixOS/nixpkgs/tree/master/lib/fileset#file-set-library). This would include arguments for why the library is design the way it is, such as why these specific functios were chosen, that alternatives would be worse, etc.
> 
> In particular I feel like the amount of conversion functions is a bit too much, could this be improved?

Sure I'm happy to break it into multiple PRs and add a design document. How many chunks should I split it into or how small should I make the PRs?

I worked with @kylerisse on designing the library. All the functions that go into `getNetworkProperties` are useful and necessary for people in networking (so all the `cidrTo*` functions). So everything but `ipAndBitMaskToCidr` and `ipAndSubnetMaskToCidr` are necesarry; these functions let you go in reverse which might be helpful to others.
