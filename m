From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Fri, 21 May 2021 16:13:05 +0000
Message-ID: <123720.rc637043835@nixpkgs.nixlore.dev>
In-Reply-To: <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r637043835
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -501,7 +510,7 @@ else # [ -n "$rollback" ]
>          )
>          pathToConfig="$profile"-${systemNumber}-link
>          if [ -z "$targetHost" ]; then
> -            ln -sT "$pathToConfig" ./result
> +            ln -sfT "$pathToConfig" ./result

I found another inconsistency with creating ./result`:
When doing a rollback with a preexisting link, it causes the error ```ln: failed to create symbolic link './result': File exists```. This does not happen on regular rebuilds, Nix just overwrites the file.

Is it fine to include this fix in this PR or should I open a seperate one?
