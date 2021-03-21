From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Sun, 21 Mar 2021 12:10:48 +0000
Message-ID: <110762.r617013011@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#pullrequestreview-617013011
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool idea! My thoughts are the following:

* The code is a bit hard to read. More comments explaining and less aliases for stuff we know would be nice :)
* I feel like this module is *too* magic. I'd prefer it if `environment.shellPkgs` was namespaced *per Shell*  (i. e. `environment.shellPkgs.fish, …), alternatively `programs."${shell}".shellPkgs` could also be interesting. This would have the following benefits in my eyes:
  * Users generally want to install stuff *for* a specific shell, not specific stuff for all shell which then only supports one shell anyways.
  * If someone wants to install a zsh package, but uses say fish, with `environment.shellPkgs` it may be confusing why it didn't work. If it was namespaced we could add an assertion to make sure that doesn't happen or make evaluation fail.
* The extra output is a neat idea, but also not nice that we duplicate everything effectively. Maybe there is an alternative solution like (ab)using `passthru` and adding a `supportedShells` list or something.
* Needs documentation in the `nixpkgs` manual, so packagers know how to package a shell package to support this.

Just my 2 cents, let me know what you think on those points!
