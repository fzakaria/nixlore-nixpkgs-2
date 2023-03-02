From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Move to lib.getExe
Date: Thu, 02 Mar 2023 16:27:08 +0000
Message-ID: <218269.r1322182747@nixpkgs.nixlore.dev>
In-Reply-To: <218269@nixpkgs.nixlore.dev>
References: <218269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218269#pullrequestreview-1322182747
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The module doesn't evaluate, e.g. when trying to build `tests.gitea.postgres` I get the following error:

```
error: undefined variable 'gitea'

       at /home/ma27/Projects/nixpkgs/nixos/modules/services/misc/gitea.nix:251:19:

          250|         type = types.either types.str types.path;
          251|         default = gitea.data;
             |                   ^
          252|         defaultText = literalExpression "package.data";
(use '--show-trace' to show detailed location information)
```
