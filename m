From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Sun, 23 May 2021 03:54:36 +0000
Message-ID: <124080.c846497381@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-846497381
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks helpful - the `packages` argument in particular.

What's the use case for a non-executable `bash.writeScript`? Is that for something which would be sourced by another shell script and not run directly? If non-executable, should it have the shebang line? What would a non-executable `bash.writeScriptBin` be for?

I use `writeScriptBin` a lot in my config, and one thing that I always wanted is an attribute containing the path of the script itself. I use this overlay, but it would be nice to have it built in.
```
self: super: {
  writeShellScriptBin' = name: text:
    let drv = self.writeShellScriptBin name text;
    in drv // { exe = "${drv}/bin/${name}"; };
}
```
