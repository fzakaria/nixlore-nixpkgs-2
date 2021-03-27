From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Sat, 27 Mar 2021 17:45:27 +0000
Message-ID: <117731.rc602767018@nixpkgs.nixlore.dev>
In-Reply-To: <117731.rc602636142@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev> <117731.rc602636142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#discussion_r602767018
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraforming/Gemfile b/pkgs/applications/networking/cluster/terraforming/Gemfile
> @@ -0,0 +1,3 @@
> +source "https://rubygems.org"
> +
> +gem 'terraforming'

I don't think that's necessary, in fact, I think it'll do more harm than good. The Gemfile.lock/gemset.nix already lock to a specific version and whenever I run the updater script I expect to just grab the latest and greatest for me to test and submit as PR; Having to explicitly have to edit the Gemfile defeats the whole point of the updaterScript. The only useful usecase I can see for this is to roll out a bug/security fix for a specific pinned version which we can do temporarily at the time of that update.
