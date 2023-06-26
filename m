From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 08:12:51 +0000
Message-ID: <225513.c1606942837@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1606942837
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fedeinthemix 

> I've tried to make a simple plot, but it fails

The fact that you have a "Precompiling Plots" line in your output makes me suspect you have a `~/.julia` folder which is affecting your results. Can you try without any extraneous Julia depots? Plotting has always worked fine for me.

> Can I ask why you didn't contribute to my PR instead of starting from scratch?

I was not aware of this PR. FWIW I've seen `buildFHSUserEnv` solutions attempted in the past and they've never looked great. I think the concept is un-Nixy. There are also some different design goals; I didn't want to check in another big file like your `pkgs/development/julia-modules/default.nix` which inflates the Nixpkgs repo and has to be constantly updated.

If anyone can provide examples of artifacts or packages that don't work with this PR's approach, I'd be happy to take a look. As far as I'm aware, the current PR provides good support for the Julia packages in the General registry.
