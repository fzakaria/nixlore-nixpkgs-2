From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Sun, 18 Jun 2023 20:03:10 +0000
Message-ID: <234888.c1596252025@nixpkgs.nixlore.dev>
In-Reply-To: <234888@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#issuecomment-1596252025
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream builds the latest vscode and pulls the language servers from it. It doesn't actually have the source for the servers or have them as dependencies, it extracts them from the vscode build (hence the name) and thinly wraps them

If I understand correctly, that's true when we are using github repository as a source. It contains build scripts to extract it from vscode. But the package published to npm have the code included (because that's the purpose of it — provide an easy method to install language servers without vscode).

Usually I'm all for building from source. But I'm not sure about this case.

> If there's an uncaught exception, it definitely isn't working.

Maybe someone else will comment. I tested only json-language-server. It works when builded either with vscode or vscodium.
