From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix double quoted strings in meta.description
Date: Fri, 01 Jan 2021 09:44:06 +0000
Message-ID: <108099.rc550751540@nixpkgs.nixlore.dev>
In-Reply-To: <108099@nixpkgs.nixlore.dev>
References: <108099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108099#discussion_r550751540
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
> @@ -73,7 +73,7 @@ in
>        systab = mkOption {
>          type = types.lines;
>          default = "";
> -        description = ''The "system" crontab contents.'';
> +        description = "The "system" crontab contents.";

```suggestion
        description = "The \"system\" crontab contents.";
```
That should fix the evaluation error.
