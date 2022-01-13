From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 13:02:04 +0000
Message-ID: <154764.rc783936151@nixpkgs.nixlore.dev>
In-Reply-To: <154764@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783936151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -33,17 +33,17 @@ buildPythonPackage rec {
> [...]
>      # test_fork-after_monkey_patch fails on aarch64 on hydra only
>      #   AssertionError: Expected single line "pass" in stdout
> -    nosetests --exclude test_getaddrinfo --exclude test_hosts_no_network --exclude test_fork_after_monkey_patch
> -
> +    # test_dns_methods_are_green fails on x86_64
> +    #   AssertionError: Expected single line "pass" in stdout
> +    nosetests --exclude test_getaddrinfo --exclude test_hosts_no_network --exclude test_fork_after_monkey_patch \
> +    --exclude test_dns_methods_are_green

I am the maintainer of eventlet and it builds on hydra. Why is this change necessary?
