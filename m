From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto module prohibits some configurations
Date: Sat, 09 Jan 2021 21:15:07 +0000
Message-ID: <107355.c757368319@nixpkgs.nixlore.dev>
In-Reply-To: <107355@nixpkgs.nixlore.dev>
References: <107355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107355#issuecomment-757368319
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using mosquitto on a NixOS server. When I migrated that host from Arch (i.e. from mostly upstream configuration files) it was highly confusing that mosquitto wasn't working as expected out-of-the-box. NixOS provides "secure by default" ACLs (which are IMO worthless without also enforcing SSL), which I had to undo by configuring `aclExtraConf`. I think this should be moved into a `recommendedSecuritySettings`-Option (this is inspired by the `nginx`-Module), which I would leave off by default.

Regarding `persistence=true`: I didn't know this! I just checked and my server is running with persistence enabled in a situation where it is undesirable! I see no reason to change the upstream default at all, or would at least add an option to make this discoverable.

Regarding the listeners: I like your proposed solution. I would add a `defaultListener`-Option (enabled by default) for simple deployments (this would be the analog to the upstream config file). The existing `host`- and `port`-Options could configure that default listener, if there is interest in keeping the options.

Im also not sure how to deal with the breaking changes; I personally think they are justified in this case, but I'm not sure if there is a NixOS policy that would apply here. I would be interested in more maintainer/user feedback.
