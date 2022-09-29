From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: 1.25.0+k3s1 -> 1.25.2+k3s1
Date: Thu, 29 Sep 2022 15:59:20 +0000
Message-ID: <193376.c1262486509@nixpkgs.nixlore.dev>
In-Reply-To: <193376@nixpkgs.nixlore.dev>
References: <193376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193376#issuecomment-1262486509
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing in `aarch64-linux`:

$ nix build .#k3s.passthru.tests.single-node
![image](https://user-images.githubusercontent.com/5861043/193080772-d7b57b42-338b-4b69-893b-2887cc9ee6ad.png)

logs: https://termbin.com/me16

> Exception: command `k3s check-config` failed (exit code 2)

> CONFIG_CGROUP_FREEZER: missing (fail)

Fails same way at:

$ nb k3s.passthru.tests.multi-node

![image](https://user-images.githubusercontent.com/5861043/193081896-51a789dc-216b-46d5-a1be-de8ebb8b0c26.png)
