From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Mon, 07 Dec 2020 09:57:36 +0000
Message-ID: <100403.c739809156@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-739809156
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we want to maintain the approach of building an ever-growing chain of bootstrap jdks. It might make more sense to e.g. bootstrap with adoptopenjdk.

That is what we do, right? (except on i686 where adoptopenjdk is not available, according to the comment)

> It's also the case that any explicit dependencies on `jdk13` or `jdk14` are just tech debt that's gonna come due in a pretty short timeframe (~6 mos, AIUI) -- when OpenJDK stops publishing updates to them, do we mark them insecure? Or remove them from `all-packages.nix` and update explicit dependencies to `jdk15` etc.?

I would like to remove them - that was part of my motivation for #105924: if we can use that to easily fetch various JDK's for development purposes, dropping openjdk14 from the 'real' packages would not be a big deal anymore.
