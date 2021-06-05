From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hashedMirrors are trusted return correct data
Date: Sat, 05 Jun 2021 12:34:10 +0000
Message-ID: <125792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125792
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Hashed mirrors are trusted to return the correct data and error out otherwise. If a hashedMirror returns wrong data without an error status, the build fails (it might not be able to even produce an output path from the bad data).

Incidentally, the default hashedMirrors is **http**://tarballs.nixos.org which can freely be intercepted.
Can that be upgraded to https without breaking bootstrapping or similar? (because of potentially missing SSL certs?) @edolstra

**To Reproduce**
Steps to reproduce the behavior:

An easy way to repro would be to put a website that returns bad data with 200 on any requested file into hashedMirrors but I can't think of any easily accessible ones unfortunately.

**Expected behavior**
A clear and concise description of what you expected to happen.

The data should be verified to actually have the wanted hash and the next mirror should be chosen if it's bad.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

My router is currently being stupid by intercepting cURL's http traffic and trying to redirect to the "kids not allowed" page for some strange reason. Internet works just fine everywhere else (including http in Firefox and Safari).

In my case, trying to fetch gave me a very confusing "failed to produce output path" error.

Related https://github.com/NixOS/nixpkgs/issues/2284

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125792
