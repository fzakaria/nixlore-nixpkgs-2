From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the GitHub Copilot plugin in Rider
Date: Mon, 27 Mar 2023 16:55:32 +0000
Message-ID: <223399.c1485497867@nixpkgs.nixlore.dev>
In-Reply-To: <223399@nixpkgs.nixlore.dev>
References: <223399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223399#issuecomment-1485497867
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is bad, it has nothing to do with logins. The file `~/.local/share/JetBrains/Rider2022.3/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux` is pointing to the wrong dynamic linker and needs to be patchelf'd.

```
$ nix-shell -p
$ patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) copilot-agent-linux
```
You'll have to repeat this step after every plugin update and ideally after every system update because $NIX_CC can get garbage collected.
