From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Mon, 14 Mar 2022 13:03:55 +0000
Message-ID: <164034.rc825923828@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r825923828
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -470,13 +471,13 @@ sub handleModifiedUnit {
> [...]
>  
>  %unitsToRestart = map { $_ => 1 }
> -    split('\n', read_file($restartListFile, err_mode => 'quiet') // "");
> +    split("\n", read_file($restartListFile, err_mode => "quiet") // "");
>  
>  %unitsToReload = map { $_ => 1 }
> -    split('\n', read_file($reloadListFile, err_mode => 'quiet') // "");
> +    split("\n", read_file($reloadListFile, err_mode => "quiet") // "");

Careful, `"\n" != '\n'`.
