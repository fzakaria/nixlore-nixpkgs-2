From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:20:53 +0000
Message-ID: <255781.rc1329120275@nixpkgs.nixlore.dev>
In-Reply-To: <255781.rc1329114806@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.rc1329114806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329120275
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -21,6 +21,11 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X main.version=${version}" ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = lazydocker;
> +    version = "Version: ${version}";

oh so this doesn't have to be super strict string matching? it just searches for the version inside the output?
