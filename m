From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: support top level INI keys
Date: Sat, 10 Apr 2021 12:10:59 +0000
Message-ID: <118925.c817126906@nixpkgs.nixlore.dev>
In-Reply-To: <118925@nixpkgs.nixlore.dev>
References: <118925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118925#issuecomment-817126906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, that hadn't crossed my mind yet. Pretty unfortunate.

Under the assumptions that a) we can check beforehand if such a collision could occur (in the service's documentation) and b) in practice these collisions are somewhat rare, I would propose the following solution:

We make it configurable to turn this feature on and off and add the option to bind it to a special section (whose name is configurable) instead in case there may be collisions. By default, this would be turned off.

This would ensure that:

* Module authors have to actively configure/enable the feature and will check if there may be collisions or not and decide accordingly.
* In case a collision may be happening, module authors will have to choose a name for the global section and then also (hopefully) document it via the `freeformType` submodule.
* We don't pollute the type description of module options unnecessarily with global sections support it is arguably pretty bulky.

The downside of this is of course that it would have an unusual interface for users in case the global section is named instead of top-level due to possible collisions. Essentially we would choose convenience (in a lot of cases) over consistency (with a few cases).

What do you think? I'm happy to implement either solution pretty much.
