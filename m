From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 07:35:33 +0000
Message-ID: <147551.c980519093@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980519093
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even in the external builder case, instead of `myMapSetup = toShellMapFile "myMap" testData` and `source $myMapSetup`, one could just as easily write `myMapCode = toShellMap testData` and `eval "declare -A myMap=$myMapCode"`, which is much clearer that it’s creating an associative array. I don’t see the advantage of wrapping this in a file.
