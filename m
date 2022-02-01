From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 18:05:26 +0000
Message-ID: <157645.c1027135215@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1027135215
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sharnessExtensions argument lifts test helpers to a package level that works independent of a particular project. So, people can go and write generic sharness-docker-helper functions that other projects can rely on (and that get updated when the docker interface changes).

This sounds similar to what I'm hoping resholve can do for Nix-built Shell projects in general.

> ... under the assumption that those generic test-helpers are also constructed with `resholvePackage` before included in sharness, this would resolve the whole dependency issue for sharness users.

Looking at the link makes me think it'll be a little more tricky, since it looks like the extension invokes functions from the sharness core. On the way to deciding what external commands are "missing", resholve has to try to account for the possibility that they're actually an alias/builtin/function. In a ~normal `X sources library Y` relationship, resholve will read into the library to understand the available identifiers. (This is where all of the directives at the end of a resholved output come into play). 

This strategy starts to break down when the relationship is flipped or very dynamic. Since the extensions likely depend on the core, they'll probably need to either get resholved together or have the built core already available. It should be tractable, but I imagine supporting it cleanly will entail a little think on the API and potentially a little feature work in resholve.

How much work would you guess it'd take to stub out a smoke test that uses an extension? (I imagine it's worth adding one in passthru.tests to have something to iterate against to ensure it works and has tolerable UX/DX.)
