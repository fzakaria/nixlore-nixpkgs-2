From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokete: fix version test
Date: Sun, 14 May 2023 14:47:54 +0000
Message-ID: <231854.rc1193160627@nixpkgs.nixlore.dev>
In-Reply-To: <231854.patch.15c18b6319bf@nixpkgs.nixlore.dev>
References: <231854@nixpkgs.nixlore.dev> <231854.patch.15c18b6319bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231854#discussion_r1193160627
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pokete/default.nix b/pkgs/games/pokete/default.nix
> @@ -41,7 +42,8 @@ python3.pkgs.buildPythonApplication rec {
>    passthru.tests = {
>      pokete-version = testers.testVersion {
>        package = pokete;
> -      command = "pokete --help";
> +      command = "${faketty}/bin/faketty pokete --help";
> +      version = "v${version}";

doesn't the default version work?
