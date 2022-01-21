From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 15:14:23 +0000
Message-ID: <155851.c1018599133@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018599133
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I do directly read the quicklisp dependency data, then do some merging on it in the importer to capture dependencies of dependencies etc. 
> 
>Most stuff that I tried building this way just worked - in case of problems a common one was a dependency on a "slashy" system. I ignore those in the importer because to it, a unit of granularity is the system, not the `.asd` file (that's why these files are created as necessary) - but "slashy" systems belong to the "root-name-part.asd" file. At the time I didn't know how to handle that, but maybe there is a way.

There have been Quicklisp releases in the past with some more interesting problems in dependency data (which is where quicklisp-to-nix takes its motivation).

>One of the cool things that I'm thinking about would be the ability to run Nix builds of the entire Quicklisp on Nix orgs' Hydra servers - probably a gazillion bugs would be uncovered. At least for sbcl/ccl where they have pretty fast compilers (?) Not really sure how that would look from resoures/political side.

Even now CCL doesn't build 100% of lispPackages. SBCL might be doable. Quicklisp is actually somewhat small, so running everything on SBCL will probably end up doable even locally. And as we monotonically grow the set of packages we grab, just maxing it would not be that much of a surprise… 

I don't think we'd uncover any meaningful bugs, because entire Quicklisp is built before release and a package needs to build at least somewhere to not be removed. We would get a somewhat better tool for impact measurement for SBCL upgrades, though.

>Could you expand some more about the precompilation concept? If the concern is recompiling all libs for each wrapper, then that's not the case - the lisp packages themselves get compiled once (`sbclPackages`), then any lisp wrappers (`sbclWithPackages`) reuse that without recompiling anything (they just put together a wrapper shell script). Sorry, maybe I didn't understand your previous question correctly so the answer could be misleading.

Ooh, that's better, I misunderstood you, sorry. I interpreted some of the «all together» as compilation of the packages only once they are all gathered together into an environment.
