From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Fri, 08 Sep 2023 18:14:31 +0000
Message-ID: <253561.rc1320196980@nixpkgs.nixlore.dev>
In-Reply-To: <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1320196980
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pcre # libpcre2.pc
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/JUCE-${finalAttrs.version}/* $out/bin
> +    rmdir $out/bin/JUCE-${finalAttrs.version}
> +    rm -rf $out/include
> +    rm -rf $out/lib

Why?
