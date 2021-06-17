From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Thu, 17 Jun 2021 11:32:17 +0000
Message-ID: <126599.rc653478397@nixpkgs.nixlore.dev>
In-Reply-To: <126599.rc650874237@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.rc650874237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r653478397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uade123/default.nix b/pkgs/applications/audio/uade123/default.nix
> @@ -1,25 +1,74 @@
> [...]
> +  ];
>  
>    enableParallelBuilding = true;
> +
>    hardeningDisable = [ "format" ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/mod2ogg2.sh \

Thats wrong. Debian removes the script extensions but whatever, I will patch the things that I use over time.

https://www.debian.org/doc/debian-policy/ch-files.html#scripts

> When scripts are installed into a directory in the system PATH, the script name should not include an extension such as .sh or .pl that denotes the scripting language currently used to implement it.
