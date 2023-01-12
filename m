From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 12 Jan 2023 09:10:05 +0000
Message-ID: <203011.c1380016635@nixpkgs.nixlore.dev>
In-Reply-To: <203011@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#issuecomment-1380016635
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! It seems like it would be easy to add `rulesets`, however, the checking of validity of the rules is a whole other issue.

I can see that in some cases, it would be problematic to have it spin up a VM (I am guessing that it doesn't work, in some deployments), however, the idea is to know of any mistakes during build, and not deployment.
Would it make sense to include a switch/option, which would enable checking of firewall rules in VM, and then otherwise make a systemd service that could do the checking? 

Ie. it could be another service, which the actual switching depends on.
