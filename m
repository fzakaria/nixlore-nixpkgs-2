From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Thu, 22 Oct 2020 07:08:55 +0000
Message-ID: <101094.c714281665@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-714281665
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The information differs per platform; for example, the trace comes through a package for Linux kernel which isn't available (`-qa`) for darwin.  And the information isn't "stored"... you execute the `*.nix` files with some settings (a Turing-complete language) and generate JSON from the resulting `*.drv` files (essentially).

> Couldn't the cli tool still get the info for all the packages that didn't have a problem?

That actually might be a bug in the `--json` mode, at a quick look at least.  Without `--json` the packages with assertions and throws are intentionally skipped.  The tool lives in https://github.com/nixos/nix
