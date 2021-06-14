From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Mon, 14 Jun 2021 15:52:17 +0000
Message-ID: <126599.rc651072143@nixpkgs.nixlore.dev>
In-Reply-To: <126599.rc650874237@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.rc650874237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r651072143
X-GitHub-Login: OPNA2608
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

I disagree. There is no rule that executables in bin must have no extension. In Nixpkgs alone there are thousands of scripts under bin that retain their extension. And no other big distro / package manager with an UADE package removes the extension from this script. Why would you want to introduce inconsistency?

I want to maintain this package, and I think the extension is fine. :)
