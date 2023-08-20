From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Lemmy Caddy config static path handling
Date: Sun, 20 Aug 2023 14:21:26 +0000
Message-ID: <249612.c1685297752@nixpkgs.nixlore.dev>
In-Reply-To: <249612@nixpkgs.nixlore.dev>
References: <249612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249612#issuecomment-1685297752
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `leaveDotGit` to the `src`, and `git` to `extraBuildInputs`, but git was saying `fatal: not a git repository (or any of the parent directories): .git`.

I did a really dirty workaround around this - I used `writeShellScriptBin` to write a shell script called `git` that would just `echo ${src.rev}` and added it to `extraBuildInputs`, and it seems to have worked somewhat. It fetches from `/static/0.18.4/js/client.js` for me now. I've made the Caddy handler this:
```
handle_path /static/*/* {
  root * ${uiPackage}/dist
  file_server
}
```
and it seems to handle it properly too.
