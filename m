From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Wed, 12 Oct 2022 10:29:51 +0000
Message-ID: <195505.rc993283040@nixpkgs.nixlore.dev>
In-Reply-To: <195505.patch.b6f2a1382d5f@nixpkgs.nixlore.dev>
References: <195505@nixpkgs.nixlore.dev> <195505.patch.b6f2a1382d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505#discussion_r993283040
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/domination.nix b/nixos/tests/domination.nix
> @@ -2,6 +2,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "domination";
>    meta = with pkgs.lib.maintainers; {
>      maintainers = [ fgaz ];
> +    broken = true; # times out after a couple hours

Huh. I wonder what changed. The test is still the same but now it doesn't get recognized.

Could you instead change the `wait_for_text` below to

```python
machine.wait_for_text(r"(New Game|Start Server|Load Game|Help Manual|Join Game|About|Play Online)")
```

This fixes it, and should make it much more robust
