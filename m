From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:52:40 +0000
Message-ID: <237540.rc1852958370@nixpkgs.nixlore.dev>
In-Reply-To: <237540.rc1852915858@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.rc1852915858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852958370
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    prism-model-checker-unwrapped
> +    java
> +  ];
> +
> +  postBuild = ''
> +    rm -rf $out/bin
> +    mkdir --parents $out/bin
> +    for f in $(ls ${prism-model-checker-unwrapped}/bin); do

this does not do the same thing. Your change would give the whole path, while I only want the filename
