From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.44.1 -> 2.49.0
Date: Thu, 04 May 2023 09:44:49 +0000
Message-ID: <226727.c1534427974@nixpkgs.nixlore.dev>
In-Reply-To: <226727@nixpkgs.nixlore.dev>
References: <226727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226727#issuecomment-1534427974
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's due to https://github.com/NixOS/nixpkgs/commit/35b5ea83e3005cfc58ae9b3e545195608ea276c8 (#226675)

Also, https://github.com/Azure/azure-cli/releases/tag/azure-cli-2.48.1 has been released in the meantime.
From what I can tell, it still wants `azure-mgmt-resource==22.0.0`[^1][^2].

But you can try adding another `--replace` to
https://github.com/NixOS/nixpkgs/blob/1a411f23ba299db155a5b45d5e145b85a7aafc42/pkgs/tools/admin/azure-cli/default.nix#L26-L32

[^1]: https://github.com/Azure/azure-cli/blob/azure-cli-2.48.1/src/azure-cli/setup.py#L116
[^2]: https://github.com/Azure/azure-cli/blob/azure-cli-2.48.1/src/azure-cli/requirements.py3.Linux.txt#L72
