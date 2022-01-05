From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Wed, 05 Jan 2022 14:43:16 +0000
Message-ID: <153594.c1005745162@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1005745162
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> "inputSrcs": [
>       "/nix/store/6b1v21x04fxr6w84nl8424xd2x6r304g-lib",
>       "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh",
>       "/nix/store/an5jjcrjay229b0kfckyza3dnfif0kzh-nixos",
>       "/nix/store/ns935b2vvx5i7hwmlz8c8bdxz1frhhxm-pkgs-lib"
>     ],
> ```

This looks as expected for a non-flake eval. Without `builtins.storePath` we can't do better.

> the best we can think of right now is to inject a differentiator from the flake

That's kind of what's happening after my last commit here, except it errs on the safe side, rather than assuming pure eval is off for non-flake usage.

It's not as good as we hoped, but at least it doesn't break and is more efficient for flake users.
