From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hydra updates 2
Date: Mon, 16 May 2022 22:46:20 +0000
Message-ID: <172242.c1128210348@nixpkgs.nixlore.dev>
In-Reply-To: <172242@nixpkgs.nixlore.dev>
References: <172242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172242#issuecomment-1128210348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to have broken this widely used way to test evaluate jobsets: `hydra-eval-jobs -I . pkgs/top-level/release-my-jobset.nix`. This has also broken the maintenance scripts in `maintainers/scripts/haskell`. You'll now be greeted with a lot of:

```
error: not an absolute path: '.'
```

Using an absolute path gives you:

```
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
```

cc @grahamc
