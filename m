From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detekt: init at 1.22.0
Date: Wed, 25 Jan 2023 05:14:52 +0000
Message-ID: <211352.rc1086212581@nixpkgs.nixlore.dev>
In-Reply-To: <211352.patch.6b4e2bd5680e@nixpkgs.nixlore.dev>
References: <211352@nixpkgs.nixlore.dev> <211352.patch.6b4e2bd5680e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211352#discussion_r1086212581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    makeWrapper ${jre_headless}/bin/java $out/bin/${pname} --add-flags "-jar $src"
> +  '';
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    $out/bin/${pname} --version | grep -q "${version}"
> +  '';

We have a helper for this: `testers.testVersion`
