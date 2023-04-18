From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: fix version, only build the main package
Date: Tue, 18 Apr 2023 22:39:30 +0000
Message-ID: <226894.rc1170632119@nixpkgs.nixlore.dev>
In-Reply-To: <226894.rc1170441697@nixpkgs.nixlore.dev>
References: <226894@nixpkgs.nixlore.dev> <226894.rc1170441697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226894#discussion_r1170632119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-BE/UnJw5elHYmyB+quN89ZkrlMcTjaVN0T2+h8cpPS8=";
>  
> +  subPackages = [ "." ];
> +

Most of those tests either verify logic or require networking. Since we don't supply any libraries or patch the program itself, there is little value in taking the extra work to make all tests run.
