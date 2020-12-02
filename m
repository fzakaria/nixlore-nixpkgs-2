From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 08:57:34 +0000
Message-ID: <105469.c737089667@nixpkgs.nixlore.dev>
In-Reply-To: <105469@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#issuecomment-737089667
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that's a nice starting point: now, we know we have to wait for a service! Do you know which one (`cloud-init` or `sshd`)?
Because we would be much better to avoid a `sleep` in the test (it consumes unneeded seconds). Instead, we should find something to detect the service is ready.
