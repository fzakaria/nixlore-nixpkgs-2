From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sat, 19 Mar 2022 16:11:36 +0000
Message-ID: <121015.c1073036619@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#issuecomment-1073036619
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk I would prefer `master`, because the manual should document the version of the code it itself came from! (In general, with monorepos, there is a tendency to hit issues where the mono repo in affect refers to / depends on prior versions of itself, and I think that is no good!)

The maintenance burden is very real, however, and I don't want to sweap that under the rug. It's a lot of up-front the work, but I think the answer is doing a (very!) technical solution for this:

- The links are written without reference to github or any branch, in a custom URI syntax of our choosing.
- Next to the docs are snippits of what we expect those links to point to. Maybe they are named with the URI for easy lookup.

As part of the docs build:
- A linter that can understand those URLs checks that the text snippit matches the URL
- A pass on the markdown turns our custom URI into a github URL referring to the right branch (`master` for unstable docs, `release-*` for stable docs, etc.)

We thus ensure the docs are in sync with no manual auditing effort, and as a bonus make the release process easier (no need to update the URLs, keep them updated with backports, etc.). Bonus, in addition to links we can have the same method for code snippets that render in the docs too!

This is a lot of work, but I think it is *extremely* valuable, as it would allow us to document Nixpkgs with *far, far* more textual references in a way is sustainable with respect to human effort and avoiding the damage of false out of date documentation (arguably worse that no docs at all!)
