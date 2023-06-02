From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Fri, 02 Jun 2023 09:13:05 +0000
Message-ID: <223593.c1573414009@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1573414009
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your PR supports idea-ultimae up to build 231.8770.66, but in current nixpkgs-unstable it's build 231.9011.34 (and it supports copilot 1.2.7, also), so home manager gave me an error:
> 
> ```
> error: Jetbrains IDEs with build 231.9011.34 are not in nixpkgs. Try update_plugins.py with --with-build?
> ```
> 
> However, I want a quick fix, so I currently uses a dirty hack
> 
> ```nix
> jetbrains.plugins.addPlugins (jetbrains.idea-ultimate // { buildNumber = "231.8770.66"; }) [ "17718" ]
> ```
> 
> and it works. However, I'd like to have a quick way specifying the plugin's URL (and `installPhase`, etc) directly regardless of compatible IDEs and build number. Are you willing to provide such a function?

Try adding a derivation to the list of plugins, that skips all checks
