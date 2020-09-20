From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sun, 20 Sep 2020 06:27:50 +0000
Message-ID: <98304.c695751292@nixpkgs.nixlore.dev>
In-Reply-To: <98304@nixpkgs.nixlore.dev>
References: <98304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98304#issuecomment-695751292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These worktree related messages are certainly sort of confusing. Would it be possible to hide them?

I ran:

```
nix-shell maintainers/scripts/update.nix --argstr package gotify-server --argstr commit true
```

And currently the command hangs with this diff:

```diff
diff --git i/pkgs/servers/gotify/vendor-sha.nix w/pkgs/servers/gotify/vendor-sha.nix
index f9e648a957e..e16c76dff88 100644
--- i/pkgs/servers/gotify/vendor-sha.nix
+++ w/pkgs/servers/gotify/vendor-sha.nix
@@ -1 +1 @@
-"1in4gzmrgb6z7p5fnz33f88g5l0vki2xlxlllk5wy9icp4h3h9sd"
+""
```

And these messages by update.py:

```
 - gotify-server-2.0.18: UPDATING ...
 - gotify-server-2.0.18: DONE, no changes.
```
