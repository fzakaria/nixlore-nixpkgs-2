From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve support for the rr debugger in nixos containers
Date: Sun, 04 Oct 2020 07:35:16 +0000
Message-ID: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several factors contibuted to having some difficulty with using rr ( https://github.com/mozilla/rr ) in a nixos container (which is based on systemd-nspawn, I use https://github.com/erikarvstedt/extra-container) - my ordeal can be observed here: https://github.com/mozilla/rr/issues/2696#issuecomment-702869449 .

The summary is
- rr has not had a release for a long time, during which they have accumulated improvements also related to error checking
- systemd-nspawn makes it difficult (in fact impossible) to fully disable seccomp

I think the necessary steps to help here is
- [x] bump the rr package version to the tip of the master branch, at least until there is a new release. Upstream stated this should be fine in https://github.com/mozilla/rr/issues/2696#issuecomment-702438759
- [ ] create an rr related config option (restricted to containers?) that adds the necessary systemd-nspawn seccomp permissions
- [ ] create a service "wrapper" https://github.com/NixOS/nixpkgs/issues/100443

cc @thoughtpolice @nbp because maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99535
