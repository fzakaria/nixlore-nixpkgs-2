From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Mon, 03 Apr 2023 14:42:12 +0000
Message-ID: <224479.c1494455986@nixpkgs.nixlore.dev>
In-Reply-To: <224479@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#issuecomment-1494455986
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original motivation behind the builder is that it provides a way to bootstrap Linux builds on a macOS machine without having access to an existing Linux builder.  The reason it works is because `darwin.builder` is built by hydra.nixos.org and cached at cache.nixos.org.

To see the issue, suppose that you have a macOS machine and you don't have access to a Linux build machine.  If you change the default settings for `darwin.builder` and attempt to build and and run that the build will fail because (A) the build is not cached and (B) you don't have access to an `{x86_64,aarch64}-linux` build machine so there's no way to create the non-default builder.

However, you can work around this problem if you do this:

- First, build and run `darwin.builder` with the default settings (since that is cached)

- Now (while the default `darwin.builder` is running) build `darwin.builder` with your preferred non-default settings (but don't run it just yet, because the first builder is still running)

  This build succeeds because now you have access to a Linux builder (the first `darwin.builder` that you launched)

- Shut down the first (default) builder and now run the non-default builder
