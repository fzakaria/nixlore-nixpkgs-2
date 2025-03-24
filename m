From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 2.11.2 -> 2.12.0
Date: Mon, 24 Mar 2025 19:06:30 +0000
Message-ID: <196654.c2749143756@nixpkgs.nixlore.dev>
In-Reply-To: <196654@nixpkgs.nixlore.dev>
References: <196654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196654#issuecomment-2749143756
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @SuperSandro2000

I believe there is a mistake in the `postPatch` code introduced here. The directory to be removed is `pkg/e2e/` as you can see in the compose file tree [here](https://github.com/docker/compose/tree/v2.12.0/pkg/e2e) for this tag.

Using `rm -rf e2e/` does nothing and the build only passes when `doCheck = false`, which is the case here but it's not correct per se. If one wants to perform the tests and set it to true this will fail due to the `e2e` package.

Should I open a PR to correct this?
