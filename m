From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k6: 0.38.3 -> 0.39.0
Date: Tue, 26 Jul 2022 17:34:27 +0000
Message-ID: <182772.rc930243417@nixpkgs.nixlore.dev>
In-Reply-To: <182772.rc928556555@nixpkgs.nixlore.dev>
References: <182772@nixpkgs.nixlore.dev> <182772.rc928556555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182772#discussion_r930243417
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    doInstallCheck = true;
>    installCheckPhase = ''
>      $out/bin/k6 version | grep ${version} > /dev/null
>    '';
>  
> +  postInstall = ''

Yes. If you cross compile i.e. hostPlatform is aarch64 and buildPlatform is x86_64, than you cannot run your $out/bin/k6 binary compiled for aarch64 on x86_64.
