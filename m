From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codelldb inside of vscode-lldb extension doesn't work
Date: Mon, 19 Jun 2023 00:17:11 +0000
Message-ID: <160874.c1596320159@nixpkgs.nixlore.dev>
In-Reply-To: <160874@nixpkgs.nixlore.dev>
References: <160874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160874#issuecomment-1596320159
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually https://github.com/NixOS/nixpkgs/pull/236915 only resolves the libcodelldb.so issue. The original issue of missing liblldb.so still exists somewhat. Yet a working `codelldb` binary can be found after that PR at
> $(nix show-derivation github:NixOS/nixpkgs/nixpkgs-unstable#vscode-extensions.vadimcn.vscode-lldb | jq -r '.[].outputs.out.path')/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb

Help is wanted to resolve the path issue of the adapter sub package :smiling_face_with_tear:
