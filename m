From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.brottsplatskartan: init at 1.0.5
Date: Tue, 26 Jan 2021 09:23:28 +0000
Message-ID: <110816.c767413934@nixpkgs.nixlore.dev>
In-Reply-To: <110816@nixpkgs.nixlore.dev>
References: <110816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110816#issuecomment-767413934
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still have the romantic idea of beging able to install Home Assistant and be ready to go. No waiting till all required dependencies are installed during the first start, start again because g++ is missing and again because some devel libs are not present.
> 
> Approx. 90 % of the dependencies are very low maintenance. And the rest seems to be covered as those are broadly used Python modules. It's undeniable that at every new packages introduces possible risks and the possibility for extra work in the future.
> 
> I guess that in the meantime 50 % of Home Assistant's dependencies are present. It will not be possible to provide every dependency in the end due to licensing issues and other reasons but let's say 90 %. This would give one the option to run home automation in a very lean and highly customizable way without permanently depending on a internet uplink after the installation.

I certainly see the benefit of that and it's why I started the Home Assistant module for NixOS a couple of years back. However, I just don't see normal Home Assistant users choosing to run it on NixOS. Those who do are enthusiasts who are able to package the dependencies they miss anyway.
The problem with Home Assistant is that the direction it's taking is orthogonal to the principles behind NixOS:
* The dynamic installation of dependencies certainly makes sense for novice users but is downright scary for anyone who is used to installing packages with a package manager. Reminds of e.g. the Dropbox client for Linux downloading a binary to `$HOME/...` and exec'ing that. Luckily, `--skip-pip` solves that issue.
* As far as I know, the NixOS module is still not able to work around the onboarding process and there is no upstream documentation of how to skip it. That means that the configuration is not actually entirely declarative.
* Configuration can in principle be done in YAML but it seems like Home Assistant is moving towards configuration from the web interface. That isn't a problem if everything can still be configured in YAML and all options are properly documented. But I'm not sure that's the case.

To be fair, I haven't had a real look at Home Assistant in a long time, so my information might be outdated.
