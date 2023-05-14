From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokete: fix version test
Date: Sun, 14 May 2023 14:50:31 +0000
Message-ID: <231854.rc1193161016@nixpkgs.nixlore.dev>
In-Reply-To: <231854.rc1193160627@nixpkgs.nixlore.dev>
References: <231854@nixpkgs.nixlore.dev> <231854.rc1193160627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231854#discussion_r1193161016
X-GitHub-Login: figsoda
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

the default version picks up the wrong line
```
Usage: /nix/store/f2mlz7c7ls0v11mb5jdg54fwbaahvgk6-pokete-0.9.1/share/pokete/pokete.py (<options>)
```
with this change it picks up the line with the version output
```
Pokete Grey Edition v0.9.1
```
