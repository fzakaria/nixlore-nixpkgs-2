From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: 1.5.8 -> 1.6
Date: Fri, 25 Dec 2020 21:08:19 +0000
Message-ID: <107512.rc548911986@nixpkgs.nixlore.dev>
In-Reply-To: <107512.rc548747030@nixpkgs.nixlore.dev>
References: <107512@nixpkgs.nixlore.dev> <107512.rc548747030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107512#discussion_r548911986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuset/default.nix b/pkgs/os-specific/linux/cpuset/default.nix
> @@ -1,27 +1,37 @@
> [...]
>  
> -  propagatedBuildInputs = [ ];
> +  propagatedBuildInputs = with pythonPackages; [
> +    configparser
> +    future
> +  ];
> +
> +  patches = [ ./fix-parenthesis.patch ];

Either commit is fine for me.
