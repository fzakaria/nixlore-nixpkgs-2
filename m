From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Tue, 30 Jun 2020 09:23:32 +0000
Message-ID: <91761.c651674395@nixpkgs.nixlore.dev>
In-Reply-To: <91761@nixpkgs.nixlore.dev>
References: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-651674395
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to work on a PR but I would like some feedbacks on what is best to do.

Currently master is using systemd 254 so I am basing my work on the man pages of this version. But let's take the example of this recent change https://github.com/systemd/systemd/commit/de697db05b08464180af4a257f6df88b00d60b9e.

Should I leave the possibility to use the old `PrefixRoute=` option so that NixOS users can use the module with an older systemd version? If yes, what is the oldest version of systemd that we should support? 

Or should I only allow the new `AddPrefixRoute=` option in v245 and remove `PrefixRoute=`?

You may see where I am going here, the tight control of this module makes it lack flexibility.

@flokli: I see you [migrated](https://github.com/NixOS/nixpkgs/commits/master/pkgs/os-specific/linux/systemd/default.nix) to newer versions of systemd. I imagine you have valuable inputs on this?
@wkennington: you [added](https://github.com/NixOS/nixpkgs/commit/045132a9b096a22cb6f84210fcd5223b9a770d62) the assertions, any thoughts on this?
