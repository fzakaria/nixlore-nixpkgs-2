From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Thu, 05 Jan 2023 15:00:50 +0000
Message-ID: <208793.rc1062570502@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1062158241@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1062158241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1062570502
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -138,11 +138,157 @@ pkgs.mkShell rec {
> [...]
> +
> +    sdkmanager-packages-test = pkgs.runCommand "sdkmanager-packages-test" {
> +      buildInputs = [ androidSdk jdk ];
> +    } ''
> +      output=$(sdkmanager --list)
> +      installed_packages_section=$(echo "''${output%%Available Packages*}" | awk 'NR>4 {print $1}')
> +
> +      if [[ ! $installed_packages_section =~ "build-tools;30.0.3" ]]; then

I thought that as well because it would make my life easier, but they are tests and supposed to be separated/independent. On the other hand, I just put them in one test, named `sdkmanager-packages-test`, because I wanted to run `sdkmanager --list` as less as possible. But in the end you are right! as long as they are all in the same block of code why not run them on a loop! Let me fix it.
