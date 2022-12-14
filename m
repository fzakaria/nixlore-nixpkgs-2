From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Wed, 14 Dec 2022 11:51:08 +0000
Message-ID: <206061.rc1048375131@nixpkgs.nixlore.dev>
In-Reply-To: <206061.patch.6c61c436cf8f@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev> <206061.patch.6c61c436cf8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#discussion_r1048375131
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -248,6 +266,7 @@ in
>    };
>  
>    modsecurity-nginx = {
> +    name = "modsecurity";

Same name as `modsecurity` ~since this is an older version of the same module. Maybe it should be deprecated.~ Never mind, I misread. One is from the `ModSecurity` repo, the other is from `ModSecurity-nginx`.

It doesn't make sense to use both at the same time, right?
