From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.systemdSecurity: init
Date: Sun, 13 Dec 2026 17:39:16 +0000
Message-ID: <601927.rc4905321042@nixpkgs.nixlore.dev>
In-Reply-To: <601927.patch.86d2c18cdd5b@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev> <601927.patch.86d2c18cdd5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927#discussion_r4905321042
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/systemd-security/default.nix b/pkgs/build-support/testers/systemd-security/default.nix

[commenting on this file for threading's sake]

we strongly question this checks anything of value. the numbers returned by `systemd-analyze security` are generally questionable. at best, `systemd analyze unit.kind` gives you a list of attributes you might want to consider for a given service. the numeric score is a poor proxy of that; the numbers don't tell you whether a service is hardened for its practical use cases, and it's very possible that services scored "OK" do not prevent against the attacks that matter or those that score "HIGH" risk make complete sense for their needs. we worry that encouraging use of this poor proxy for hardening would be antithetical to folks looking at what hardening flags *actually* make sense to toggle for a given package, and would generally lead to increased worry about hardening that doesn't make sense to apply in many cases. there are already cases in the `nixos/` subtree where folks apply systemd hardening flags that do not meaningfully improve security properties in practice, but do so in order to improve the score. there's no *harm* in extra flags (if they don't break anything), but we worry about systematically *encouraging* the use of them as a metric.

it's also generally not very actionable? in nixos modules, we can generally change up the module to increase the general hardening parameters of the service. we don't tend to do that in packages; we ship unit files exactly as upstreams provide them, modulo some fixes to binary paths and such. so this sort of check evaluates whether *upstream* has packaged something to our satisfaction, with little actual path to immediately fixing it other than potentially making an upstream change. 

this is also very subject to change with systemd versions. if systemd adds new hardening parameters to the scores and shifts the balance, upstreams may not use them immediately, and suddenly these tests start failing because the score went over the defined threshold. we worry that that would lead to more noise than anything. we don't want to be constantly adjusting thresholds if systemd changes happen.

when it comes to, for example, `testers.testVersion`, there's at least *slightly* more change of checking packaging bugs, e.g. to make sure someone didn't forget to update the `src` `hash` or to make sure the binary runs with all runtime libraries loaded in. we see no such purpose here; you're evaluating an upstream file to check that it… i dunno, didn't drop a bunch of declarations since the last time you used it? that seems rather niche and poorly fills a space better covered by reviewing upstream updates (since folks should *at least* be reading upstream diffs to build system and packaging code when submitting/reviewing updates, we hope). we fail to see the widely applicable value here.

we have no particularly desire to engage further with a claude-written pr, but we figured we'd drop our directional feedback here for those who do care to engage with it.
