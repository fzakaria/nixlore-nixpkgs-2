From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 06 Sep 2022 18:47:45 +0000
Message-ID: <188322.rc964058197@nixpkgs.nixlore.dev>
In-Reply-To: <188322.rc962298951@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.rc962298951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r964058197
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36238,7 +36238,10 @@ with pkgs;
>  
>    xzoom = callPackage ../tools/X11/xzoom {};
>  
> -  yabai = callPackage ../os-specific/darwin/yabai { };
> +  yabai = callPackage ../os-specific/darwin/yabai {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa Carbon ScriptingBridge;
> +    inherit (darwin.apple_sdk_11_0.frameworks) SkyLight;
> +  };

Applied your suggestion, saw it uses some different libsystem stuff with the change. Assuming thats benefitial.
