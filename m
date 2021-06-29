From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Tue, 29 Jun 2021 20:37:37 +0000
Message-ID: <115474.c870899532@nixpkgs.nixlore.dev>
In-Reply-To: <115474@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#issuecomment-870899532
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, 1.27.1 with the latest nodePackages fails with the use of a deprecated function:
```
WARNING: the generated configuration is a snapshot of what is currently announced. Some of the prefixes d
on't have ROA objects associated or are RPKI invalid. Please, verify the config file by hand!
Done!
Error: The file prefixes.yml is not valid yml: Function yaml.safeLoad is removed in js-yaml 4. Use yaml.l
oad instead, which is now safe by default.
    at _loop (/nix/store/iq2y43lb2k3wyiajp8sgx0q266k61yqx-bgpalerter/share/bgpalerter/src/inputs/inputYml
.js:131:24)
    at /nix/store/iq2y43lb2k3wyiajp8sgx0q266k61yqx-bgpalerter/share/bgpalerter/src/inputs/inputYml.js:191
:24
    at new Promise (<anonymous>)
    at InputYml._loadPrefixes (/nix/store/iq2y43lb2k3wyiajp8sgx0q266k61yqx-bgpalerter/share/bgpalerter/sr
c/inputs/inputYml.js:109:14)
    at /nix/store/iq2y43lb2k3wyiajp8sgx0q266k61yqx-bgpalerter/share/bgpalerter/src/inputs/inputYml.js:75:
24
    at runMicrotasks (<anonymous>)
    at processTicksAndRejections (internal/process/task_queues.js:95:5)
```
This is where I want to bring [this HN comment](https://news.ycombinator.com/item?id=27371665) up. To quote the author:

> For example, when I was working on Nix, the canonical mechanism for updating a single Node package in the Nix repository was to run a script that updated all (yes, all) Node packages in the repo. When I pointed out all the ways that this was an impractical approach, the response was that it's actually a good thing because that way the Node packages in the repo don't get get stale (!) This was one of a few examples I encountered where the devs didn't seem to be aware of how unusable Nix was in real world cases.

I have to agree with their point here. We want to deliver upstream's original intent, and when the upstream clearly specifies [which exact versions of dependencies](https://github.com/nttgin/BGPalerter/blob/6093be426f0ce6e7a99b7829f7df5a50e4684031/package-lock.json) they want to use in their lock file, we should respect that and use those exact versions. Yes, it's deprecated. And yes, we should bump up to 1.28.1 and things will be alright. But this whole thing is *impossible* to maintain without silently breaking things everywhere (here the program starts but does not work). BGPAlerter is part of my monitoring system, and I expect it to work and keep working.

Not a dig at the JavaScript folks, but npm is not a very disciplined ecosystem of packages. Many packages there are goofy and don't care about semver. And here we are, ignoring semver *completely* (this is even worse than `pythonPackages` where we at least do things semi-manually).

The developer experience is abysmal as well, to say the least. This PR and https://github.com/NixOS/nixpkgs/pull/126664 are just two examples of endless merge conflicts resulting from frequent completely unchecked change-the-world updates to a single file. To add to this madness, `generate.sh` took 24m 31.9s to run while I'm typing this whole thing out. I'm not using some awful commercial ISP - This is the internet at my university where I'm actually able to saturate the gigabit line rate for a lot of things, and npm is hosted on a CDN.

**Now for the actionable part.** "6000 lines is a too much code for a single package." is a valid concern, but we have had alternative approaches where we use fixed-output derivations and don't interfere with language-specific package managers. In the spirit of `cargoSha256` for `buildRustPackage`, can we have `npmSha256` for JS packages that use the npm ecosystem? For npm packages, `package-lock.json` includes not only the versions but also the content hashes for all dependencies. By default, `npm install` will automatically update the lock file if it does not match the developer-managed `package.json`, but there is `npm ci` which will simply fail the installation. Combined with `--ignore-scripts` it should produce deterministic outputs usable for our purposes. I have created a [simple proof-of-concept](https://github.com/zhaofengli/fetch-node-modules-demo).

Okay, thank you for listening to my TED talk. Updated the PR to bump the package to 1.28.1 and re-generate the packages with `generate.sh`. I may have silently broke an indeterminable amount of packages, but this is what we do, right? :man_shrugging:
