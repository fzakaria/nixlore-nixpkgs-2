From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically mark packages broken
Date: Wed, 03 Aug 2022 20:17:50 +0000
Message-ID: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Intro

I'm considering building some kind of tool that can automatically mark a package broken if it fails to build.

I'd like some feedback as to how such a tool should work and what it should do exactly.

## Requirements

- Hydra is input for determining broken packages
  - e.g. I was thinking about following trunk and nixpkgs-unstable-aarch64-darwin
- Package must be broken for x amount of time (I'd like some input on this, what about 3 months?)
- Before commiting, the tool should validate that nixpkgs still evaluates on the given platform
- The tool should generate a commit message with information like:
  - (at least) broken since <date>
  - URL to hydra overview page (is this useful?)
  - (optional) maybe some lines of the build log?
- Should only mark direct failures, not builds where dependencies fail
- Only mark `meta.broken` for the platforms it's supported for
- Only mark `meta.broken` for the platforms where the build fails, e.g. if `linux` is supported and `aarch64-linux` builds but `x86_64-linux` doesn't, the result should be `meta.broken = (stdenv.isLinux && stdenv.isx86_64);` (or something that has the same meaning)
- (nice to have) put meta.broken on right location in meta (as last entry?)

## Open questions

- What if a build is broken on the 4 platforms hydra typically builds (x86_64-{linux,darwin}, aarch64-{linux,darwin}? Should it mark `meta.broken = true;` to mark broken for _all_ platforms? I think it makes sense since we otherwise cannot track it it's healthy anyway.
- What if someone is just fixing the build and then a mark-broken PR is merged? -> I'd say that that's an acceptable risk and that it's easy to unmark a package broken again, especially with a good commit message giving some background about when and how.

## Feedback (from matrix)

- @SuperSandro2000 What if channels are out of sync? -> I think if we pick a reasonable time like 3 months or longer, a desync of channels shouldn't be that common (assuming the target is unstable/master, that is)
- @mweinelt We need a timestamp when things are marked broken -> is a commit not good enough with `git blame`? It has a timestamp by itself. Anyway, should also be easy to add a date after the `broken = <platform>`.

## Initial draft

FYI, I already made an initial implementation that can make a list of all packages on trunk with their build status and can then filter the broken packages out of that list: https://github.com/Mindavi/nixpkgs-mark-broken. Doesn't have any documentation yet, still hacking on it. But I thought it might be useful to discuss with the community if they have some ideas/opinions before submitting any PRs with this.

## Related issues

- https://github.com/NixOS/nixpkgs/issues/39282

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185049
