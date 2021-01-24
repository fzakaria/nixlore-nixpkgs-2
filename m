From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sun, 24 Jan 2021 10:49:59 +0000
Message-ID: <110394.c766327137@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#issuecomment-766327137
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need to revert any changes to zigbee2mqtt because of
> 
> ```
> Auto-merging pkgs/development/node-packages/node-env.nix
> Automatic merge went well; stopped before committing as requested
> error: stack overflow (possible infinite recursion)
> ```

I updated the PR to make only the minimal changes to make things evaluate for zigbee2mqtt, which indeed seems to make nixpkgs-review start again.

I'm curious how you found out zigbee2mqtt was the problem here - `nix-env -f . -qaP --xml --out-path --show-trace --meta` works without problems for me so didn't give any insight.
