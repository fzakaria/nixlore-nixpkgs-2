From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucci: 0.1.0 -> 1.5.4
Date: Tue, 26 Apr 2022 08:10:57 +0000
Message-ID: <167544.rc858416135@nixpkgs.nixlore.dev>
In-Reply-To: <167544.patch.209c579d7fc5@nixpkgs.nixlore.dev>
References: <167544@nixpkgs.nixlore.dev> <167544.patch.209c579d7fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167544#discussion_r858416135
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gucci/default.nix b/pkgs/tools/text/gucci/default.nix
> @@ -1,29 +1,31 @@
> [...]
>    };
>  
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "sha256-rAZCj5xtwTgd9/KDYnQTU1jbabtWJF5MCFgcmixDN/Q=";
> +
> +  ldflags = [ "-s" "-w" "-X main.AppVersion=${version}" ];
> +
> +  passthru.tests.version = {

```suggestion
  passthru.tests.version = testers.testVersion {
```
