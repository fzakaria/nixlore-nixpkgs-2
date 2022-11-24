From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: 0.3.1 -> 0.4.0
Date: Thu, 24 Nov 2022 05:32:17 +0000
Message-ID: <202610.rc1031071734@nixpkgs.nixlore.dev>
In-Reply-To: <202610.rc1031030057@nixpkgs.nixlore.dev>
References: <202610@nixpkgs.nixlore.dev> <202610.rc1031030057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202610#discussion_r1031071734
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/ouch/default.nix b/pkgs/tools/compression/ouch/default.nix
> @@ -12,36 +12,34 @@
> [...]
> -    completions=($releaseDir/build/ouch-*/out/completions)
> -    installShellCompletion $completions/ouch.{bash,fish} --zsh $completions/_ouch
> +    installManPage artifacts/*.1
> +    installShellCompletion artifacts/ouch.{bash,fish} --zsh artifacts/_ouch
>    '';
>  
> -  GEN_COMPLETIONS = 1;
> +  OUCH_ARTIFACTS_FOLDER = "artifacts";

it makes the build script build completions and man pages
