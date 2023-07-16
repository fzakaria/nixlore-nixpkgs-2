From: "sashkachan" <sashkachan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steampipe doesn't start
Date: Sun, 16 Jul 2023 12:09:57 +0000
Message-ID: <215945.c1637067751@nixpkgs.nixlore.dev>
In-Reply-To: <215945@nixpkgs.nixlore.dev>
References: <215945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215945#issuecomment-1637067751
X-GitHub-Login: sashkachan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DewaldV 
As you found out, steampipe pulls postgres binaries to embed the database. This means that it's not build by Nix, and without some out-of-band patching, the binaries do not work.

There are a few ways I found to resolve this:
- Use patchelf
- Use external postgres database  as described here - https://steampipe.io/docs/reference/env-vars/steampipe_workspace_database
- Try running with nix-ld - https://github.com/Mic92/nix-ld This should provide shims to make it more consistent with other distributions in where they place linkers

This last method seemed like the least effort, and worked out of the box for me.
