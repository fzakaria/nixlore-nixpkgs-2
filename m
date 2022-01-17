From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Mon, 17 Jan 2022 20:46:59 +0000
Message-ID: <152957.c1014875828@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#issuecomment-1014875828
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more disabled tests, and no segfaults!

I've bumped this to the (unreleased) `0.5.2` because the last release appeared to have some cxx standard issues that are only pronounced when using the new ceres (`std::integer_sequence<>`...), hotfixing which would've left a bunch of runtime errors.

**I think the derivation is ready to be merged.** Now that everything works I would reach out the upstream developers: hopefully they'd be willing to cooperate and remove the need for all the patches I've introduced. If that works out, I'll open a follow-up PR to remove the ad hoc hacks and ensure integration with `nixpkgs-update`

---

One more thing, I've been checking shebangs manually as follows:
```
nix build .#python3Packages.opensfm
./result/bin/opensfm_run_all ${opensfm-src}/data/berlin # modifies data/berlin in-place
```
(there's been a lot of issues with shebangs)

How should I automate this sort of a test?
