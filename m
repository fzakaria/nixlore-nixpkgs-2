From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Thu, 21 Jul 2022 22:55:02 +0000
Message-ID: <182397.c1192009640@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1192009640
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've tried to use this extension with `pkgs.vscode-extensions.extensionsFromVscodeMarketplace` but it fails down the line. I'll try to get the exact error to post here.

EDIT:
Seems like the "prebuilt" containers work (at least the `C# (.NET)` template at least did), but custom ones don't.

Error reproduction steps:
1. Ctrl + Shift + P
2. `Remote-Containers: Add Development Container Configuration Files`
3. Select `Debian`
4. Select `bullseye`
5. In additional features, select the following:
  - Dotnet CLI (latest version)
  - Node.js (via nvm) and yarn (lts version)
6. Select "Reopen in Container" on the dialog that pops up on the bottom left (if you miss it, run the `Developer: Reload Window` command)

The following error is output:
```
[2022-07-21T23:02:41.542Z] Error: EACCES: permission denied, open '/tmp/vsch-ggg/container-features/0.242.0-1658444561523/local-cache/devcontainer-features.env'
```
(full log output, `devcontainer.json` and `Dockerfile` [in this gist](https://gist.github.com/GGG-KILLER/f344d1a42970d62fcd8343934e96bcdc))
