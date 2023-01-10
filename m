From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyrsa: 3.0.8 -> 3.1.1
Date: Tue, 10 Jan 2023 10:35:16 +0000
Message-ID: <207911.rc1065608397@nixpkgs.nixlore.dev>
In-Reply-To: <207911.rc1059149090@nixpkgs.nixlore.dev>
References: <207911@nixpkgs.nixlore.dev> <207911.rc1059149090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207911#discussion_r1065608397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -1,33 +1,37 @@
> [...]
> +
>      substituteInPlace $out/bin/easyrsa \
> -      --subst-var out \
> -      --subst-var-by openssl ${openssl.bin}/bin/openssl
> +      --replace /usr/ $out/ \
> +      --replace '~VER~' '${version}' \
> +      --replace '~GITHEAD~' 'v${version}' \
> +      --replace '~DATE~' '1970-01-01'

> (For example, 22.11 -> 2022-11-01).

That date is for reproducibility. It would probably trigger some test failures somewhere when we change that frequently. It is better to just stick to it. Please keep it as is. For zip 1.1.1980 is fine, too.
