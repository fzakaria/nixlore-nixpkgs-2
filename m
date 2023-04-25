From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Tue, 25 Apr 2023 13:43:27 +0000
Message-ID: <228139.rc1176540217@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#discussion_r1176540217
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -61,7 +61,7 @@
>              selfTargetTarget = pythonOnTargetForTarget.pkgs or {}; # There is no Python TargetTarget.
>            };
>            hooks = import ./hooks/default.nix;
> -          keep = lib.extends hooks pythonPackagesFun;
> +          keep = self: { inherit (self) wrapPython; };

would be ideal to splice wrapPython too so i could move forward with https://github.com/NixOS/nixpkgs/pull/204387
