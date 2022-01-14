From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Fri, 14 Jan 2022 08:52:28 +0000
Message-ID: <154764.rc784663166@nixpkgs.nixlore.dev>
In-Reply-To: <154764.rc783936151@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.rc783936151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r784663166
X-GitHub-Login: gador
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

It didn't build on my two x86_64 systems w/o excluding this test. 
I started working on the old PR, which was based on an old revision of the master branch of nixpkgs. Something must have changed, because now it isn't necessary anymore. 
I reverted the change.
