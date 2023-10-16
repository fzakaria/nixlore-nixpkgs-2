From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Mon, 16 Oct 2023 19:20:44 +0000
Message-ID: <256230.c1765130519@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1765130519
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Added a test for blender as suggested by @the-furry-hubofeverything in https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1760634358
- [x] Updated the PR description to reflect that the approach can be used (is already being used) to manage generic GPU workloads, addressing https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1761540863
- [ ] I'm going to rewrite the structure of the NixOS module and of the hook's config in a bit
- [x] I'd like to switch to the approach described by @Kiskae in https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1762883674. Specifically, I want to expose the GPU checks such that they can be run outside the sandbox (what we use to verify our builds are correct, the user may utilize to verify the host configuration). These checks can then be wrapped to be exposed in `passthru.tests` to run with `requiredSystemFeatures`, or to be run as NixOS tests with PCI passthrough when somebody comes around to implement that
