From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add new restic options for NixOS module
Date: Fri, 03 Jun 2022 00:10:08 +0000
Message-ID: <175965.rc888507786@nixpkgs.nixlore.dev>
In-Reply-To: <175965.patch.d9e3b1fafe3c@nixpkgs.nixlore.dev>
References: <175965@nixpkgs.nixlore.dev> <175965.patch.d9e3b1fafe3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175965#discussion_r888507786
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -1,96 +1,104 @@
> [...]
> +      echo "backupPrepareCommand"
> +    '';
>  
> -        meta = with pkgs.lib.maintainers; {
> -          maintainers = [ bbigras i077 ];
> -        };
> +    backupCleanupCommand = ''
> +      echo "backupCleanupCommand"

Do we have a way of verifying these commands actually get run? For example, maybe these commands could write to (or just `touch`) a file and we later check that the file exists in the `server.succeed()` part of the test script. Otherwise, there's not much of a point to adding these to the test.
