From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consul VM tests are failing with lost consensus
Date: Thu, 18 Jun 2020 01:30:40 +0000
Message-ID: <90613.c645714503@nixpkgs.nixlore.dev>
In-Reply-To: <90613@nixpkgs.nixlore.dev>
References: <90613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90613#issuecomment-645714503
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has a great explanation and recommended fix: https://github.com/hashicorp/consul/issues/8118#issuecomment-645330040

Test fix and more added tests in PR #90701.

Key change: `autopilot.min_quorum = 3`.

**I recommend every Consul user to read that linked comment and the updated test** to understand the upstream-recommended rolling reboot/upgrade procedure.
