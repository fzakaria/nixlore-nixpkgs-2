From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium needs new/additional maintainers
Date: Mon, 24 Oct 2022 19:58:42 +0000
Message-ID: <197609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197609
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently the main/only maintainer but I'm getting too slow to resolve build errors in time. Plus a bus factor of one is of course not good. The main task/challenge is to keep Chromium building. Minor changes to the Nix build expressions are regularly required to deal with new build regressions/failures. We have `chromiumBeta` and `chromiumDev` in Nixpkgs so that we can fix build errors in advance (ideally at least `chromiumBeta` should build before it hits the stable channel - this is currently not the case: Chromium M107 will hit the stable channel tomorrow but the build is still broken: https://github.com/NixOS/nixpkgs/issues/195631).

I've started documented everything relevant a while ago in https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/browsers/chromium but I'll probably need to update some details that have changed in the meantime.

The main requirements for a Chromium maintainer are probably the following:
- Time and dedication (fixing build failures isn't that challenging but it can take quite a while and iteration times are high (at least without tricks like `breakpointHook`, etc.))
- A powerful build machine (something I'm currently lacking which is also a problem... :o). I'd recommend a powerful CPU with at least 6 cores (even with 6 cores a build should take a few hours) and at least 50 GB of free disk space.
- Experience with Nix(pkgs) and fixing build failures
- Ideally commit access to Nixpkgs (there are regular updates, all updates are very security critical and should be merged timely, and all updates need to be backported)
- Probably frustration tolerance (packaging software from Google isn't really fun for multiple reasons and Chromium is so large that it's also a huge mess)
- Git knowledge (patches, backporting commits, and interacting with the Chromium source-code)

Chromium maintainers should ideally also be added to Google Chrome, ChromeDriver, and Ungoogled Chromium as those packages are heavily intertwined.

I'll try to keep maintaining Chromium for now but I'm already past schedule for M107 (https://github.com/NixOS/nixpkgs/issues/195631) and I'm not sure anymore for how much longer my motivation will suffice (I'll try to keep it up for a smooth transition though).

Feel free to ask questions (I might currently be a bit slow to respond though).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197609
