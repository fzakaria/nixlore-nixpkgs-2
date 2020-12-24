From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: 1.5.8 -> 1.6
Date: Thu, 24 Dec 2020 21:01:24 +0000
Message-ID: <107512.rc548748169@nixpkgs.nixlore.dev>
In-Reply-To: <107512.rc548747030@nixpkgs.nixlore.dev>
References: <107512@nixpkgs.nixlore.dev> <107512.rc548747030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107512#discussion_r548748169
X-GitHub-Login: thiagokokada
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

@SuperSandro2000 This is based on a fork of mine that I may delete in the future (I was planning to take the ownership of this project but I am not so sure nowadays). So I don't think it is a good idea to use `fetchPatch` in this case since this commit may be garbage collected in the future.
