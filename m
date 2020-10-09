From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some node packages broken with `npm ERR! Maximum call stack size exceeded`
Date: Fri, 09 Oct 2020 18:08:20 +0000
Message-ID: <100077.c706328336@nixpkgs.nixlore.dev>
In-Reply-To: <100077@nixpkgs.nixlore.dev>
References: <100077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100077#issuecomment-706328336
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar
> Could you try to regenerate the node files?

Of course. And it results in the same failure.
Regenerating `node-packages.nix` does not even change the drv hash of `vscode-extension.vadimcn.vscode-lldb`, which is still `/nix/store/qs4ajisj9hby0cczkmq7j6c1fk9xsvs8-vscode-extension-vscode-lldb.drv`.

> Only a regular update remains from the PR now

Yeah, so it may not be the root cause.
Is it possible that the `buildNodePackage` produces a too deep `node_modules`, which eventually break `npm`?
But as far as I know, it's usually quite deep though. `npm` should handle it well. :thinking:
