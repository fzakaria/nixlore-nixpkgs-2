From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add support for Rustls backend
Date: Tue, 04 Apr 2023 11:56:05 +0000
Message-ID: <224243.rc1157136241@nixpkgs.nixlore.dev>
In-Reply-To: <224243.patch.74207b79f05f@nixpkgs.nixlore.dev>
References: <224243@nixpkgs.nixlore.dev> <224243.patch.74207b79f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224243#discussion_r1157136241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -42,9 +43,7 @@
>  # cgit) that are needed here should be included directly in Nixpkgs as
>  # files.
>  
> -assert !(gnutlsSupport && opensslSupport);
> -assert !(gnutlsSupport && wolfsslSupport);
> -assert !(opensslSupport && wolfsslSupport);
> +assert !((lib.count (x: x) [ gnutlsSupport opensslSupport wolfsslSupport rustlsSupport ]) > 1);

👍🏼
