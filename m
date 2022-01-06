From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Thu, 06 Jan 2022 22:16:19 +0000
Message-ID: <153658.rc779902778@nixpkgs.nixlore.dev>
In-Reply-To: <153658.patch.bd2672f2e5a3@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev> <153658.patch.bd2672f2e5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#discussion_r779902778
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -44,13 +54,19 @@ stdenv.mkDerivation {
> [...]
>  
>      # lttng tracing
>      lttng-ust
>  
>      gtest
>    ];
>  
> +  FONTCONFIG_FILE = fontsConf;

Probably should go next to the other env vars. And a comment why it is needed would be useful. And no need to define `fontsConf` all the way at the top, you can just use it here (keeping the scope narrow).
