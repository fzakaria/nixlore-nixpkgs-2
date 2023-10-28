From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: reduce the amount of files information is spread across
Date: Sat, 28 Oct 2023 08:10:28 +0000
Message-ID: <257731.c1783743210@nixpkgs.nixlore.dev>
In-Reply-To: <257731@nixpkgs.nixlore.dev>
References: <257731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257731#issuecomment-1783743210
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error with this change:

```
❯ ./update.sh --rev v4.2.1
Fetching source code v4.2.1
error:
       … while evaluating a branch condition

         at /nix/store/jxqmbf290yk88cil7h6yp9hvkxx38ddb-source/lib/customisation.nix:92:7:

           91|     in
           92|       if builtins.isAttrs result then
             |       ^
           93|         result // {

       … while calling the 'isAttrs' builtin

         at /nix/store/jxqmbf290yk88cil7h6yp9hvkxx38ddb-source/lib/customisation.nix:92:10:

           91|     in
           92|       if builtins.isAttrs result then
             |          ^
           93|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'applyPatches' called with unexpected argument 'version'

       at /nix/store/jxqmbf290yk88cil7h6yp9hvkxx38ddb-source/pkgs/build-support/trivial-builders/default.nix:878:5:

          877|   applyPatches =
          878|     { src
             |     ^
          879|     , name ? (if builtins.typeOf src == "path"
```
