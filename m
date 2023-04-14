From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 17:04:05 +0000
Message-ID: <201027.rc1167091143@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167091143
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -2,27 +2,75 @@
> [...]
> +            in
> +            ''
> +              mkdir -p $out/${artifactDirectory}
> +                ${lndir}/bin/lndir -silent ${artifact} $out/${artifactDirectory}
> +            '';
> +        in
> +        ''
> +          ${

Would extracting at least a few of those function uses to variables have downsides?
This is a bit too much to comprehend for my stupid head
