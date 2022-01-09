From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-agent: don't pin nix_2_4
Date: Sun, 09 Jan 2022 18:54:09 +0000
Message-ID: <154174.c1008354094@nixpkgs.nixlore.dev>
In-Reply-To: <154174@nixpkgs.nixlore.dev>
References: <154174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154174#issuecomment-1008354094
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like this to work, but `hercules-ci-cnix-*` are language bindings that are quite sensitive to changes in the C++ interface, which is allowed to change between minor releases (and rightfully so, even in my biased opinion).

I'll probably "improve" the `Setup.hs` so it can send precise and more convenient version information to the preprocessor. That will make keeping up to date a bit more feasible, but I'm not sure if that's going to be enough.

I think a good side effect of the new release schedule is that we can have more useful patch releases, so that should help with not being "out of date" as much. I am concerned about the pace of minor releases though. Maybe upstream's release automation isn't as good as their backport automation yet.

EDIT: "How" can this have a green status?
@ofborg build hercules-ci-agent
