From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Benefits / Discussion of Source Based Derivation for Brave
Date: Sat, 30 Sep 2023 06:27:40 +0000
Message-ID: <258153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258153
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue Description
Moving Brave derivation to build from source.


Currently Brave is built from a binary release, I am not anti-binary anti-source but I noticed that Brave relies on .deb files to build in Nixpkgs. This limits the platforms the package is available on to those supported by the binary release being used (only x86-64 linux as of now). 

[Brave Derivation](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/networking/browsers/brave/default.nix#L197)

# How Brave is Built
Well according to the [brave browser repo](https://github.com/brave/brave-browser),
Brave relies a lot on NPM
```bash
git clone git@github.com:brave/brave-core.git path-to-your-project-folder/src/brave
cd path-to-your-project-folder/src/brave
npm install

# the Chromium source is downloaded, which has a large history (gigabytes of data)
# this might take really long to finish depending on internet speed

npm run init
```
```
# start the component build compile
npm run build
```
# Thoughts 
While skimming over select packages, I realized some are built this way and some aren't.   
This lead me to pose some questions here for discussion. 
 1. Am I correct in assuming building from source would allow for more systems(even Darwin) to build Brave by separating the derivation from platform specific file formats like .dmg .rpm or .deb?
 2. Was there a specific reason as to why this approach wasn't taken? As a Nix Newbie, I'd like to learn from this.
 3. Would `buildNpmPackage` be a good tool to use to replace the current derivation since brave-core seems to be built with npm?
 4. What would the cons of this approach be?
 5. Would this change be something people are interested in?

# Conclusion
These are just some thoughts I while learning about Nix. Thanks for an amazing tool guys and all the hard work, hopefully I can keep learning and contribute towards nixpkgs too!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258153
