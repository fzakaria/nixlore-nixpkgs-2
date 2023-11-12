From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sun, 12 Nov 2023 22:31:40 +0000
Message-ID: <244591.c1807263672@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1807263672
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. Before merging, I'd like to see the commits split up into roughly the following:

- buildMozillaMach: add support for addon sideloading
  - sideloading is the term for silently installing extensions w/o user confirmation, as required for when users want to manage extensions declaratively.
- buildMozillaMach: add support for disabling extension signing requirements
  - this should include the refactor on librewolf and firefox-devedition
- librewolf: allow addon sideloading
  - a separate commit, since this is not a refactor but a change in behavior
- firefox: consider sideloading capability in extension handling

Feel free to explain the reasons for the relevant changes in each commit message, if you think they would be helpful.
