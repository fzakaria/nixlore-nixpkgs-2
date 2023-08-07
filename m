From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Mon, 07 Aug 2023 13:32:41 +0000
Message-ID: <247437.c1667867587@nixpkgs.nixlore.dev>
In-Reply-To: <247437@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#issuecomment-1667867587
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a flaw in this approach to support Zig 0.11. If the `.preferred_optimize_mode` field is defined to something, the build system won't accept `-Drelease-<mode>=true` and instead only accept `-Doptimize=true`.

Using the `zigHook` for such projects would fail as Zig rejects unknown flags. Thankfully, I don't think any Zig package in Nixpkgs defines this field yet.

Also, not all projects have their preferred optimisation mode as Safe. As such, I think it would be best to:
1. Set the default optimisation flag is set to `-Doptimize=true` and make it easily override-able.
2. Have the maintainer override the default optimisation flag on a per-package basis when the upstream doesn't provide one.

I say this because, unless there is a reason to think otherwise, it's safe to assume the upstream devs know what the best optimisation mode is for their own project.
