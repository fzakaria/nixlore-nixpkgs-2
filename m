From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Mon, 11 Sep 2023 11:48:13 +0000
Message-ID: <254435.c1713719381@nixpkgs.nixlore.dev>
In-Reply-To: <254435@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#issuecomment-1713719381
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, what this PR intends to fix is a bug discovered on Darwin where the generated attrs list is put into a location that is behind a symlink. Including that location in the NIX_PATH and then trying to access it results in an error like this:
```
error:
       … while calling anonymous lambda

         at «string»:9:1:

            8| # - is_derivation: The result of `lib.isDerivation <attr>`
            9| {
             | ^
           10|   attrsPath,

       error: access to canonical path '/private/var/folders/xp/9_ry6h9x6l9gh_g32qspz0_40000gp/T/.tmpFbcNO0' is forbidden in restricted mode
```
On Darwin, `/tmp` is a symlink to `/private/tmp/` and the attrs file is put in `/tmp` which means this bug is triggered every time. It should be reproducible on other platforms aswell though.

This might also be a Nix bug.
