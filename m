From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.2.2 -> 2021.2.3
Date: Thu, 11 Feb 2021 16:36:00 +0000
Message-ID: <112772.rc574649069@nixpkgs.nixlore.dev>
In-Reply-To: <112772.patch.df1b15ce54fd@nixpkgs.nixlore.dev>
References: <112772@nixpkgs.nixlore.dev> <112772.patch.df1b15ce54fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112772#discussion_r574649069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -181,7 +181,8 @@ in with py.pkgs; buildPythonApplication rec {
>    ];
>  
>    pytestFlagsArray = [
> -    "-n auto"
> +    # limit amout of runners to reduce race conditions
> +    "-n 2"

thank you, until nix gets cgroup support, my server happily gives 128 cores to everything... and I get a lot of failures :)
