From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] dependencies of fetchurl are not in the binary cache, causing a lengthy rebuild of coreutils, curl etc
Date: Sun, 07 Mar 2021 20:11:47 +0000
Message-ID: <115299.c792344156@nixpkgs.nixlore.dev>
In-Reply-To: <115299@nixpkgs.nixlore.dev>
References: <115299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115299#issuecomment-792344156
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that makes a lot of sense actually. Fixed-output derivations are only built when the output isn't already available, so when the fetcher changes, there's no need to build it, until a truly new hash needs to be downloaded.
New downloads are fetched all the time, so normally it's not a problem, but release-20.09 doesn't get quite as much changes so it can remain unbuilt for a longer time.

This problem can be solved by turning the fetchurl dependencies into proper top-level attributes. Probably a good idea to add a comment then, explaining their purpose, presumably to reduce the number of downloads in the closure of the fetcher to avoid infinite recursion.
