From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.4 -> 0.6, add manpage, add passthru.tests.version
Date: Tue, 18 Apr 2023 11:45:05 +0000
Message-ID: <226699.rc1169910180@nixpkgs.nixlore.dev>
In-Reply-To: <226699.rc1169419632@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev> <226699.rc1169419632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699#discussion_r1169910180
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -1,27 +1,40 @@
> [...]
>    enableParallelBuilding = true;
>  
> +  preBuild = ''
> +    # Fix up version number
> +    substituteInPlace version.h --replace 0.4 0.5
> +  '';
> +
>    buildInputs = [ curl ];

There is a reason to add `curl` to `nativeBuildInputs` as well? 
Maybe I misunderstood something about `{native,}BuildInputs`, but the trurl build process doesn't need host curl, only for the target.
