From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Mon, 21 Aug 2023 14:27:11 +0000
Message-ID: <248228.rc1300191689@nixpkgs.nixlore.dev>
In-Reply-To: <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev> <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228#discussion_r1300191689
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -38,6 +40,8 @@ python310Packages.buildPythonApplication rec {
>      python310Packages.gst-python
>      python310Packages.i3ipc
>      python310Packages.pygobject3
> +  ] ++ lib.optional hyprlandSupport [

`lib.optional` already wrap in an list, so if we keep this, it would wrap `wlr-randr` twice.

Use `lib.optionals` for avoiding that issue.

Pro tip: it's better to use `lib.optionals` all the time in the future.

```suggestion
  ] ++ lib.optionals hyprlandSupport [
```
