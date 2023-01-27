From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanup kernel options
Date: Fri, 27 Jan 2023 13:47:13 +0000
Message-ID: <141505.rc1088979672@nixpkgs.nixlore.dev>
In-Reply-To: <141505.patch.d4d709c2e56d@nixpkgs.nixlore.dev>
References: <141505@nixpkgs.nixlore.dev> <141505.patch.d4d709c2e56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141505#discussion_r1088979672
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -632,6 +632,9 @@ let
>        XEN_SAVE_RESTORE            = option yes;
>        XEN_SCRUB_PAGES             = whenOlder "4.19" yes;
>        XEN_SELFBALLOONING          = whenOlder "5.3" yes;
> +      XEN_SCRUB_PAGES_DEFAULT     = whenAtLeast "4.19" (option yes);
> +      XEN_STUB                    = whenOlder "5.13" (option yes);
> +      XEN_TMEM                    = whenOlder "5.3" (option yes);

These two are probable not even desirable when they were a thing.
