From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 23 Apr 2021 13:06:42 +0000
Message-ID: <93327.c825645691@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-825645691
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dnr You've  got good points. (I'd don't mean this comment as a rejection, just a clarification)

> the example given above to install Python 3.6 on Ubuntu/Debian doesn't work anymore even on Ubuntu 20.04, so I don't think it's accurate to say that other distros have solved this problem.

... and that's exactly why I'm still using nixpkgs :/ 


> you probably don't want to do that. Because of how Nix works, when you install packages from a commit, you get the package built with all its dependencies all the way down to libc at that point in time (which probably have more security vulnerabilities, etc.).


Actually that's exactly what I want to do. I'm running these environments in isolated containers. I don't care if it takes 30Gb of storage, 13 hours of compiling from source, has massive 0-day vulnerabilities, and charges my bank account $5 every time I use it. I just want the code to be 100% immune to bit-rot. Its not just spending a few minutes getting old things to work, I have teams of people spending weeks, sometime months trying to solve the "well it works on my machine" problem. I had an assignment just last week where the professor required us to use python 2.6.7 (!). Once the environment is working (vulnerabilities and all) then it becomes practical to roll dependencies forward one at a time by rolling back and debugging if there is a problem.


> The best way to do that, in most cases, would be overriding the version and/or src attribute of the package you want. You can do that easily in an overlay, or in shell.nix, or wherever you like. The package will get built from source, because you're building it against a different set of dependencies.

This is really really good to know. And thank you for the example. I would not have understood without the code and the explanation of your strategy of how you found the info.


> A final point worth noting: fundamentally, nix works with derivation hashes and not version numbers

I agree. The hash is the ID, I just want the version and name to be metadata for searchability. Actually, I wish packages couldn't be installed by name, I wish we could only search by name but had to run the install with their hash identifier.
