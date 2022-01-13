From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Thu, 13 Jan 2022 00:06:47 +0000
Message-ID: <154791.c1011563574@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1011563574
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What will happen in the case where `dns.bootstrap_dns` is defined, but `dns.bind_host` is not (or vice versa). If we know these settings are necessary for a minimally working config, does it make sense to assert both are present if `settings` is not empty?

@lunik1 In these cases, even building the config will fail - exactly in the same way as in #154775 as it was the same problem. The generated config file has a `checkPhase` where adguard verifies the configuration and fails. 

Maybe an assertion (`settings != {}` and both options missing) would make sense in general, but IIRC a coming release will allow for a list of hosts to bind to and offer an alternative name for that option (iirc it was `bind_hosts`).

Adding an option would also more or less imply setting a sensible default, and I don't like to set a default upstream DNS for *everyone*.
