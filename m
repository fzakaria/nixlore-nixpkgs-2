From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 28 Jan 2021 11:24:09 +0000
Message-ID: <105026.c768987539@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-768987539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It succeeded: https://hydra.nixos.org/eval/1645228

- - -
I usually first try to debug such issues in simpler ways like
```bash
	for platform in x86_64-{linux,darwin}; do
		echo "Testing on $platform:"
		nix-env -f . \
			--show-trace --argstr system "$platform" \
			-qa --drv-path --system --meta --xml \
			2>&1 >/dev/null # | grep -v '^trace: INFO:'
	done
```
but it doesn't catch completely every problem caught by Hydra (especially those triggered only in NixOS tests).
