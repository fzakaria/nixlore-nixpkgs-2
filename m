From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve the minizinc and minizincide package
Date: Fri, 20 Nov 2020 19:35:23 +0000
Message-ID: <104409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104409
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prerequisite: https://github.com/NixOS/nixpkgs/issues/104331

Issues:
- [ ] The extent of disabled extensions needs research, but for example minizinc needs to be compiled with gecode "built in" to be able to handle some constraints such as the `regular(array [int] of var int: x, string: r)` predicate. So there should probably be optional flags for each solver that should be supported
- [ ] The IDE as built currently is missing all default configuration and I'm not sure why or how to fix it yet
- [ ] Not strictly a minizinc issue but Gecode needs a version where the executables are wrapped with the Qt infrastructure to allow using things like the GUI" GIST" search space explorer. This is probably also relevant to other solvers.
- [ ] I'm not sure how it relates to the GIST stuff, but the CP Profiler integration should also be checked out

@Dekker1 sadly this isn't any sort of guarantee that I'll ever get around to fixing these issues in our distribution, but if you have any advice for functionality that I should check, I would appreciate the input. You can more or less assume that anything that depends on standard FHS and isn't handled by standard tooling like `--prefix=` will need to be fixed. All dependencies are passed in a sense explicitly, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104409
