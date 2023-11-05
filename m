From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Sun, 05 Nov 2023 20:02:29 +0000
Message-ID: <259774.r1714046796@nixpkgs.nixlore.dev>
In-Reply-To: <259774@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#pullrequestreview-1714046796
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259774` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- jazz2
- jazz2-content

Tested with shareware assets installed, still works fine (didn't really expect any effect there, but I was curious about the game :stuck_out_tongue:). Changes LGTM.

---

Some comments on `meta` things that weren't touched in this. Wouldn't say it's *necessary* to address them right here and now, but would be nice if they were fixed at some point:
- `jazz2-content` should get a `meta.platforms` attribute, `platforms.all` would work
  - Could also just do `meta = jazz2.meta // { description = "..."; }` and inherit it from `jazz2`
- `gpl3` license is deprecated, should be clarified to either `gpl3Only` or `gpl3Plus`
- `jazz2` should get an explicit `meta.mainProgram = "jazz2"`, implicit definition is deprecated

(Also IMO this package should be named `jazz2-resurrection` instead, just `jazz2` sounds too… official? iunno)

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
