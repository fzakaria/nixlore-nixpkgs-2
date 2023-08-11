From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpasn1: init at 20230207.0.0
Date: Fri, 11 Aug 2023 21:07:39 +0000
Message-ID: <248522.rc1291774624@nixpkgs.nixlore.dev>
In-Reply-To: <248522.rc1291746680@nixpkgs.nixlore.dev>
References: <248522@nixpkgs.nixlore.dev> <248522.rc1291746680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248522#discussion_r1291774624
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-r40czSLdjCYbt73zK7exCoP/kMq6+pyJfz9LKJLLaXM=";
> +  };
> +
> +  CFLAGS = ''-DDUMPASN1_CONFIG_PATH='"$(out)/etc/"' '';
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  patches = [ ./configpath.patch ];

Hey, thanks for your review and the detailed explanation. In this case, the used repository is a mirror, and upstream only consists of two source file that are served by a web server. So no upstream issue, and also no future fix.

Part of the program is a config/data file that is delivered with the source and read during runtime. There are some absolute paths hard coded into the tool and there is also a flag and env var to set the config path. Maybe there is a more idiomatic solution than patching the source, like a wrapper?
