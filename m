From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: init at 0.76.0
Date: Mon, 22 Mar 2021 11:48:10 +0000
Message-ID: <116941.c804001617@nixpkgs.nixlore.dev>
In-Reply-To: <116941@nixpkgs.nixlore.dev>
References: <116941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116941#issuecomment-804001617
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks nixpkgs-review on darwin

```ShellSession
$ nix-env -f /Users/siraben/.cache/nixpkgs-review/rev-64ed9a9a999bf1f8d44f8fb8dd2ee307de1aa3de-dirty/nixpkgs -qaP --xml --out-path --show-trace --meta
error: attribute 'version' missing

       at /Users/siraben/.cache/nixpkgs-review/rev-64ed9a9a999bf1f8d44f8fb8dd2ee307de1aa3de-dirty/nixpkgs/pkgs/misc/vscode-extensions/default.nix:607:44:

          606|           license = lib.licenses.epl20;
          607|           broken = lib.versionAtLeast "11" jdk.version;
             |                                            ^
          608|         };

       … while evaluating 'versionOlder'
```
