From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Thu, 31 Mar 2022 16:09:01 +0000
Message-ID: <166502.c1084794370@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#issuecomment-1084794370
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, the solution should be the same for flake and non-flake systems. I'm a bit confused though, did this use case of a different build than a target host work previously with non-flake systems? I don't think it should've worked.

While I agree that it _might_ be useful to still continue, some people rely on a different `nixos-rebuild` command, and would want it to actually fail when it doesn't build anymore. E.g. imagine someone tweaking their custom `nixos-rebuild` command, and it fails to build, they wouldn't want to use the normal `nixos-rebuild` then. I don't think continuing on a failed `nixos-rebuild` is useful, outside of it being caused due to a platform mismatch.
