From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 25 Jun 2023 15:08:14 +0000
Message-ID: <225513.c1606127568@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1606127568
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to make a simple plot, but it fails

![image](https://github.com/NixOS/nixpkgs/assets/7670450/71696099-66b7-4b35-8fad-a5e877eaac1e)

I've not studied your code, but I'll mention that about 6 months ago I also developed a `julia.withPackages` module system and to make it work I had to wrap julia with `buildFHSEnv`, see #210685. Unfortunately 1.9 changed things and I didn't have time to update it to work with it.

I also had to define some environment variables to make packages using `fontconfig` (e.g. `Images`) work, see https://github.com/NixOS/nixpkgs/pull/210685/files#diff-49d36bb134b21da2245f39b248e7fa295b4641094bc7e1fb41a565f738f0d957R33

Can I ask why you didn't contribute to my PR instead of starting from scratch?
