From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Fri, 12 May 2023 17:26:22 +0000
Message-ID: <229210.c1546061548@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1546061548
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is probably that Libsystem is conflicting with the C++ headers in nixpkgs. Instead of adding Libsystem to `buildInputs`, try manually symlinking `corecrypto` and add that path to `env.NIX_CFLAGS_COMPILE`. See [btop][1] (for `libproc.h`), [webkitgtk][2] (also for `libproc.h`), and [MoltenVK][2] (for simd stuff) for examples of this type of workaround.

[1]: https://github.com/NixOS/nixpkgs/blob/7e7c514e829a18ca954516cd845744fe617bd9eb/pkgs/tools/system/btop/default.nix#L34
[2]: https://github.com/NixOS/nixpkgs/blob/7e7c514e829a18ca954516cd845744fe617bd9eb/pkgs/development/libraries/webkitgtk/default.nix#L173
[3]: https://github.com/NixOS/nixpkgs/blob/7e7c514e829a18ca954516cd845744fe617bd9eb/pkgs/os-specific/darwin/moltenvk/default.nix#L70
