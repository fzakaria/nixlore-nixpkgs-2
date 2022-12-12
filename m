From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: skip flaky test, add figsoda as a maintainer
Date: Mon, 12 Dec 2022 23:28:36 +0000
Message-ID: <205850.rc1046491300@nixpkgs.nixlore.dev>
In-Reply-To: <205850.patch.72bb5fec7484@nixpkgs.nixlore.dev>
References: <205850@nixpkgs.nixlore.dev> <205850.patch.72bb5fec7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205850#discussion_r1046491300
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fd/default.nix b/pkgs/tools/misc/fd/default.nix
> @@ -15,10 +15,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ];
> +
> +  postInstall = ''
>      installManPage doc/fd.1
> 
> -    installShellCompletion $releaseDir/build/fd-find-*/out/fd.{bash,fish}
> +    installShellCompletion --cmd fd \
> +      --bash <($out/bin/fd --gen-completions bash) \

https://github.com/sharkdp/fd/releases/tag/v8.5.0

Looks like this changed in 8.5.0 but it wasn't mentioned in the release notes.
