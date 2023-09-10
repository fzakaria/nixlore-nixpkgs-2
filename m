From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 10 Sep 2023 10:33:32 +0000
Message-ID: <244062.rc1320742514@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1320616752@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1320616752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320742514
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +, enableClang7 ? false
> +, enableClang8 ? false
> +, enableClang10 ? false
> +, enableClang11 ? false
> +, enableClang12 ? false
> +, enableClang13 ? false
> +, # At least one clang version must be enabled.
> +  enableClang16 ? true

These versions are used as frontends for processing C/C++ input by bambu. Bambu supports one compiler per supported major version of Clang or GCC.

I replaced the flags with a list of compilers
