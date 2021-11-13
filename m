From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add an option for ExecCondition
Date: Sat, 13 Nov 2021 08:42:35 +0000
Message-ID: <142606.c967833655@nixpkgs.nixlore.dev>
In-Reply-To: <142606@nixpkgs.nixlore.dev>
References: <142606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142606#issuecomment-967833655
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this have any benefits over `serviceConfig.ExecCondition`?

This and the other script options are passed through `makeJobScript`:

https://github.com/NixOS/nixpkgs/blob/a97f20e5d822a373153dca35058462dc00a0cf5b/nixos/modules/system/boot/systemd.nix#L209-L226

Scripts are written into a sub-directory to avoid cluttering the log with lengthy derivation names.

To replicate this behaviour using only `serviceConfig.ExecCondition`, you would need to write a complex expression like `${"${pkgs.writeShellScriptBin "foo" "bar"}/bin/foo"}`. This is especially difficult to read when bar is a multi-line string.

> Also, it's IIMHO not a nice thing to use these options since most things are one-liners

Would it be possible for `makeJobScript` to return one-liners verbatim while still writing a file for longer scripts?
