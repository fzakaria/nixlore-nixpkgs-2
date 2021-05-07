From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Fri, 07 May 2021 13:13:45 +0000
Message-ID: <122023.rc628199934@nixpkgs.nixlore.dev>
In-Reply-To: <122023.rc628193738@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev> <122023.rc628193738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#discussion_r628199934
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1867,4 +1867,7 @@ self: super: {
>    # https://github.com/travitch/haggle/issues/4
>    haggle = doJailbreak super.haggle;
>  
> +  # Pass the correct libarchive into the package.
> +  streamly-archive = super.streamly-archive.override { archive = pkgs.libarchive; };

Thanks; I have moved the override.
