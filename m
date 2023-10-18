From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.38.1 -> 4.4.0
Date: Wed, 18 Oct 2023 15:11:27 +0000
Message-ID: <257696.rc1364061953@nixpkgs.nixlore.dev>
In-Reply-To: <257696.patch.0f05d404c248@nixpkgs.nixlore.dev>
References: <257696@nixpkgs.nixlore.dev> <257696.patch.0f05d404c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257696#discussion_r1364061953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -1,29 +1,82 @@
> [...]
> +, rabbitmq-c
>  , libesmtp
> +, rdkafka
>  }:
> -
> +let
> +  python-deps = ps: with ps; [
> +    pip

You are sure we need pip here? Is it used as a package manager? then it will likely not do what upstream expects it to do.
