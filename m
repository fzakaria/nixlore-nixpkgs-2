From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pesign: init at 116
Date: Fri, 22 Sep 2023 17:42:41 +0000
Message-ID: <256720.rc1334666389@nixpkgs.nixlore.dev>
In-Reply-To: <256720.rc1334648026@nixpkgs.nixlore.dev>
References: <256720@nixpkgs.nixlore.dev> <256720.rc1334648026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256720#discussion_r1334666389
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesign/package.nix b/pkgs/by-name/pe/pesign/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rm -rf $out/run
> +  '';
> +
> +  meta = with lib; {
> +    description = "Signing tools for PE-COFF binaries. Compliant with the PE and Authenticode specifications.";
> +    homepage = "https://github.com/rhboot/pesign";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ raitobezarius ];

This field is required anyway for the package to be cached on aarch64-linux (see [ofborg-eval](https://gist.github.com/GrahamcOfBorg/f8dd2b5faacad088d14003eb72a6cac5)). The value could probably be changed to `platforms.unix` later on.
