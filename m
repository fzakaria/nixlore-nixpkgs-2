From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopware-cli: init at 0.1.62
Date: Fri, 05 May 2023 07:18:10 +0000
Message-ID: <229658.rc1185770843@nixpkgs.nixlore.dev>
In-Reply-To: <229658.rc1185338564@nixpkgs.nixlore.dev>
References: <229658@nixpkgs.nixlore.dev> <229658.rc1185338564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229658#discussion_r1185770843
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shopware-cli/default.nix b/pkgs/tools/misc/shopware-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/shopware-cli \
> +      --prefix PATH : ${lib.makeBinPath [ dart-sass-embedded ]}
> +  '';
> +
> +  CGO_ENABLED = 0;

Ahh nice to know. I have removed it :)
