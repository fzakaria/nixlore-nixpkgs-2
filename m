From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpasn1: init at 20230207.0.0
Date: Sun, 13 Aug 2023 18:08:09 +0000
Message-ID: <248522.rc1292834441@nixpkgs.nixlore.dev>
In-Reply-To: <248522.rc1291746680@nixpkgs.nixlore.dev>
References: <248522@nixpkgs.nixlore.dev> <248522.rc1291746680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248522#discussion_r1292834441
X-GitHub-Login: drupol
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

Then I think if it's a patch just for getting it working with, then it was better like it was before.

If you don't want to use a local patch, you could `substituteInPlace` (_search `nixpkgs` for examples, there's hundreds_).
