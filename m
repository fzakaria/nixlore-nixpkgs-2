From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: fix error message in the throw
Date: Fri, 16 Jun 2023 12:27:03 +0000
Message-ID: <238082.c1594598929@nixpkgs.nixlore.dev>
In-Reply-To: <238082@nixpkgs.nixlore.dev>
References: <238082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238082#issuecomment-1594598929
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ lln nix-build . --argstr system x86_64-darwin -A opensmalltalk-vm
error:
       … while evaluating a branch condition

         at /home/raito/dev/github.com/NixOS/nixpkgs/lib/customisation.nix:92:7:

           91|     in
           92|       if builtins.isAttrs result then
             |       ^
           93|         result // {

       … while calling the 'isAttrs' builtin

         at /home/raito/dev/github.com/NixOS/nixpkgs/lib/customisation.nix:92:10:

           91|     in
           92|       if builtins.isAttrs result then
             |          ^
           93|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Unsupported platform x86_64-darwin: only the following platforms are supported: aarch64-linux, x86_64-linux
```
