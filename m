From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 12:23:13 +0000
Message-ID: <125076.c851454708@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851454708
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Getting experience with the behavior of the machines under load
* Dealing with failing machines
* How long does it take to build everything on a regular basis?
* How does the evaluator handle adding an additional significant number of jobs in one go?

Hydra is a significant bit of infrastructure, and adding another architecture causes a significant increase of resource utilization across the board. Going from barely nothing to all of it all the time is a massive jump. Making that jump and sticking to it can be effective at creating crisis to fix the issues, however when those issues fall on only a few people -- and very often *me*, I take offense. 

Here is my comment from before: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843470284

* [ ] I'd like to get some day to day experience with it blocking a channel that isn't the primary channel, before we go making a major commitment to the tier.
* [ ] ensure we have sufficient hardware for it in hydra
* [ ] extend our ofborg support to also evaluate aarch64-darwin deeply (this might require some tuning on ofborg)
* [ ] if possible, acquire hardware to build aarch64-darwin in ofborg as well
