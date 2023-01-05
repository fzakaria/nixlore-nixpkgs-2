From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Thu, 05 Jan 2023 06:54:51 +0000
Message-ID: <208793.rc1062158241@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1062158241
X-GitHub-Login: numinit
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

Can you do something like:

```
for section in 'ndk-bundle' 'platform-tools' 'platforms;android-23' ...; do
  if [[ ! "$installed_packages_section =~ "$section" ]; then
    echo "$section was not installed"
  fi
done
```
