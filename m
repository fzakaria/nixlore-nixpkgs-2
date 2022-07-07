From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 07 Jul 2022 06:52:54 +0000
Message-ID: <179681.rc915520269@nixpkgs.nixlore.dev>
In-Reply-To: <179681.rc911927473@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.rc911927473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r915520269
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0012-inherit-systemd-environment-when-calling-generators.patch b/pkgs/os-specific/linux/systemd/0012-inherit-systemd-environment-when-calling-generators.patch
> @@ -12,33 +12,33 @@ tries to gather environments with that they call
> [...]
> ++                // before calling systemd from stage-2-init.sh.
> +                 (void) execute_directories(
> +                                 (const char* const*) paths,
> +                                 DEFAULT_TIMEOUT_USEC,
> +                                 /* callbacks= */ NULL, /* callback_args= */ NULL,
> +                                 (char**) argv,
> +-                                ge,
> ++                                /* NixOS: use inherited env */ NULL,

applied.
