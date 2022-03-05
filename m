From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Sat, 05 Mar 2022 22:47:55 +0000
Message-ID: <134365.c1059844925@nixpkgs.nixlore.dev>
In-Reply-To: <134365@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#issuecomment-1059844925
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your attention.

> I'm curious, is this failing more than the check-config script? Since the nixos tests (exercising the containerd + docker runtimes with `enableUnifiedCgroupHierarchy = false`), I assumed that still mostly worked? If our tests are missing something important, that'd be good to know!

Right now in 21.11, a plain `servies.k3s.enable = true` causes the check-config complaint above. If I set `systemd.enableUnifiedCgroupHierarchy = true;`, `nixos-rebuild` won't work due to a conflicting definition of it.
