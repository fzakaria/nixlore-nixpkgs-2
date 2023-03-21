From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: generalize cache configuration
Date: Tue, 21 Mar 2023 08:21:46 +0000
Message-ID: <220656.rc1143018075@nixpkgs.nixlore.dev>
In-Reply-To: <220656.rc1142958425@nixpkgs.nixlore.dev>
References: <220656@nixpkgs.nixlore.dev> <220656.rc1142958425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220656#discussion_r1143018075
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -129,8 +129,8 @@ import ./make-test-python.nix (
>  
>            # test that custompackage runs both `restic backup` and `restic check` with reasonable commandlines
>            "systemctl start restic-backups-custompackage.service",
> -          "grep 'backup .* /opt' /tmp/fake-restic.log",
> -          "grep 'check .* --some-check-option' /tmp/fake-restic.log",
> +          "grep 'backup.* /opt' /tmp/fake-restic.log",
> +          "grep 'check.* --some-check-option' /tmp/fake-restic.log",

Thanks for your feedback!

The old search string ` .* ` had spaces before and after an optional command line argument. However, with having spaces on both sides the shortest accepted string would be `  ` (two spaces) or, in other words, at least one argument was required.
Prior to this PR's changes, most restic commands had the `--cache-dir=%C/restic-backups-${name}` command line argument, which would satisfy the `grep` command in question. After moving the cache location to the environment variable, present now to all restic calls of this module and not only most of them, the default `restic backup` call now has no further command line arguments and also `restic check` has lost one.
