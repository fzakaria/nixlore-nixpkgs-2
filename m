From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Sat, 24 Sep 2022 23:31:17 +0000
Message-ID: <188515.rc979330216@nixpkgs.nixlore.dev>
In-Reply-To: <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r979330216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27532,6 +27532,10 @@ with pkgs;
>  
>    filezilla = callPackage ../applications/networking/ftp/filezilla { };
>  
> +  fire = callPackage ../applications/audio/fire {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa WebKit CoreServices DiscRecording CoreAudioKit;

```suggestion
  fire = darwin.apple_sdk_11_0.callPackage ../applications/audio/fire {
    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa WebKit CoreServices DiscRecording CoreAudioKit;
```
maybe that fixes the darwin build failure already
