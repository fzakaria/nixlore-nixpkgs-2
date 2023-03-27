From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 27 Mar 2023 19:56:20 +0000
Message-ID: <222142.c1485778741@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1485778741
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the worst case scenario (we update the day before the next release), we can expect around 25% misses when trying the last final snapshot first:

On the day before texlive-2023 was released, tlpdb contained 7875 packages.
Of these 7875 packages, 5743 (73%) weren't changed since 2021-final. 1887 packages (23%) have been updated and 245 packages (3%) were new.

(these numbers are probably not entirely accurate, but should give an upper bound; I removed everything except the package names and revisions from the tlpdb files and estimated the numbers from the diffstat assuming update +1-1, new package +2 and no removals)
