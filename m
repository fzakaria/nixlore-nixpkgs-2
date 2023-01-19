From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Thu, 19 Jan 2023 01:20:56 +0000
Message-ID: <211459.c1396320480@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396320480
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracing the history of [the relevant lines](https://github.com/NixOS/nixpkgs/blob/cbd1dc1e725c4661c0ee556b8339b3c50d8a934c/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L151-L153) backwards:

1. [fb2eae08d53606823051dead0d07b6461e82ec1b](https://github.com/NixOS/nixpkgs/commit/fb2eae08d53606823051dead0d07b6461e82ec1b#diff-4efef885a98a7c3dcdc7c4cb4fcaa10480fdc0da3627afaa8f5513edc068ab35R94-R96)
2. [78be7f5a53e3945b72482a99c639f5fe8cc75fd6](https://github.com/NixOS/nixpkgs/commit/78be7f5a53e3945b72482a99c639f5fe8cc75fd6#diff-4efef885a98a7c3dcdc7c4cb4fcaa10480fdc0da3627afaa8f5513edc068ab35L94-L96)
3. [ca0c46040649ab4a6d5d7bc838b393fdcbcae10c](https://github.com/NixOS/nixpkgs/commit/ca0c46040649ab4a6d5d7bc838b393fdcbcae10c#diff-4efef885a98a7c3dcdc7c4cb4fcaa10480fdc0da3627afaa8f5513edc068ab35R94-R96) finally provides an explanation:

   > As a convenience, if only --target-host is specified, --build-host is
implicitly set to that host too. So if you want to build locally and deploy
remotely you have to explicitly set "--build-host localhost".

IMO the confusion and technical incorrectness of this magic value means that `if` statement should probably be removed. It's not like `--build-host=foo --target-host=foo` is much less convenient than `--target-host=foo`.
