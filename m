From: "fatho" <fatho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc does not build on master
Date: Sat, 04 Jun 2022 13:30:32 +0000
Message-ID: <176127.c1146612126@nixpkgs.nixlore.dev>
In-Reply-To: <176127@nixpkgs.nixlore.dev>
References: <176127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176127#issuecomment-1146612126
X-GitHub-Login: fatho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same symptom while building `vscode-extensions.vadimcn.vscode-lldb`. It too failed with exit code 243 on an `npm run webpack ...` line.

Thanks to you tracking it down to the nodejs update, I found that the biggest change was an upgrade of the included npm version from 8.5-something to 8.10 or so.

And for npm 8.6, there seems to be this matching issue: https://github.com/npm/cli/issues/4769

Apparently, it now fails when the home-directory does not exist. And inside sandboxed nix builds, there is no home directory.

I got the `vscode-lldb` build to work with a small hack, but that's obviously not a general solution:

```
      codelldb = pkgs.vscode-extensions.vadimcn.vscode-lldb.overrideAttrs (old: {
        preConfigure = ''
          mkdir /tmp/nodejs-home
          export HOME=/tmp/nodejs-home
        '';
      });
```
