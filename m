From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 22:32:19 +0000
Message-ID: <193680.c1264090435@nixpkgs.nixlore.dev>
In-Reply-To: <193680@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#issuecomment-1264090435
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Did you happen to note what the dependency chain is for bringing scandir into gimp? @stephank   took a closer look at this and his [comment](https://github.com/NixOS/nixpkgs/issues/156807#issuecomment-1263981117) in the issue makes me think that this _could_ cause real misbehavior if it's used at runtime, but that disabling the tests globally is probably fine if it's only a test dependency itself.

I'm working on researching this out for mongodb (which is what I saw as the other main thing depending on scandir that isn't coming in through gimp, a gimp plugin, resholve, or a resholved package). This has been a real PITA, but it seems like it's transiting in through the dependency on `cheetah` at the line below:

https://github.com/NixOS/nixpkgs/blob/1228cdddc651cbbb0a2c2beb1211ff2167dac42f/pkgs/servers/nosql/mongodb/mongodb.nix#L20

I'll have to keep pulling after dinner...
