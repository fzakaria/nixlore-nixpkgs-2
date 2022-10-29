From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Sat, 29 Oct 2022 16:00:28 +0000
Message-ID: <196133.c1295882385@nixpkgs.nixlore.dev>
In-Reply-To: <196133@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#issuecomment-1295882385
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, but how do I do this?

I'm neither macOS nor iOS developer, but I've managed to launch hello_world application (the one I've created with `flutter create -t app -d ios fancy_ios_app`) in iOS simulator:
1. Install & config XCode according to https://docs.flutter.dev/get-started/install/macos#install-xcode
2. run nix-shell to get flutter: `nix-shell /Users/me/Documents/code/nixpkgs -A flutter`
3. create hello world project: `flutter create -t app -d ios fancy_ios_app`
4. go to created `fancy_ios_app` folder and create `default.nix`:
```
{ pkgs ? import /Users/me/Documents/code/nixpkgs {} }:
pkgs.stdenvNoCC.mkDerivation {
    name = "fancy_ios_app";
    nativeBuildInputs = [ pkgs.flutter pkgs.cocoapods ];
}
```
5. enter to this environment `nix-shell`
6. launch ios simulator `open -a Simulator` (you may need to config some device)
7. run flutter app`flutter run -d 3D1B33DA-E714-4414-A43C-89A38C929EFE`

The main difference between your environment and my is that you've used nix's build tools and I've used one that supplied with XCode (`pkgs.stdenvNoCC`). Nix does not support iOS platform so it doesn't have `UIKit` framework (and I think not only this one), you have to use compiler and framework supplied with XCode.
