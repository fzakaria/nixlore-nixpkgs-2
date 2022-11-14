From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Mon, 14 Nov 2022 14:18:51 +0000
Message-ID: <193682.rc1021598745@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975407@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1021598745
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +
> +  postInstall = ''
> +    install -m 644 -D -t $out/share/doc LICENSE
> +  '';
> +

Yes, if we want to put a LICENSE, it'll have to be `$out/share/doc/marksman`. I didn't notice that it's in common dir, my bad.
