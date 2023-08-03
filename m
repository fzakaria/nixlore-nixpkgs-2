From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable test timeouts in meson check globally
Date: Thu, 03 Aug 2023 19:46:13 +0000
Message-ID: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So on my mac with employer-imposed antivirus snakeoil, a build of p11-kit just failed because a test timed out after 30s. Running it a few times with hot caches and with no other builds in the background made it finally pass but that really just shouldn't happen.  

We have configurable timeouts for the entire build, so I don't think we need any per-test timeouts. If a test needs a few minutes rather than a few seconds one time, so be it. That shouldn't fail an entire build IMHO.

Question to the community: Should we just disable timeouts in meson checks globally?

`meson test --timeout-multiplier 0` should do it according to [the documentation](https://mesonbuild.com/Unit-tests.html) but I'm a bit at a loss where `meson test` is even invoked or else I'd have made a PR. Perhaps meson maintainers know how this works (cc @brandonedens @AndersonTorres).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247024
