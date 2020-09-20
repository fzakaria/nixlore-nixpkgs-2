From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sun, 20 Sep 2020 07:00:43 +0000
Message-ID: <98299.rc491661207@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r491661207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,24 +1,61 @@
> [...]
> +
> +assert withHomed ->
> +  ( cryptsetup != null );
> +
>  let
>    version = "246";
> +
> +  trueFalse =  cond: if cond then "true" else "false";

`lib.boolToString`
