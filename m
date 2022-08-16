From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Tue, 16 Aug 2022 13:40:33 +0000
Message-ID: <185749.rc946793037@nixpkgs.nixlore.dev>
In-Reply-To: <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev> <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#discussion_r946793037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
> +      sha256 = x86_64-linux-sha256;
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
> +      sha256 = aarch64-linux-sha256;
> +    };
> +  }.${system} or (throw "Unsupported system: ${system}");

```suggestion
  src = let
    base = "https://github.com/ArmCord/ArmCord/releases/download";
  in {
    x86_64-linux = fetchurl {
      url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
      sha256 = "b2a583e6abbc6e5dc3f7370a33f21fc4e7963c6cbe7555e954156c77e9577261";
    };
    aarch64-linux = fetchurl {
      url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
      sha256 = "8c32a14ab8e5bdf865a6523cb4b5cec8f3f870b95f99be9661a4dd0df33aae1d";
    };
  }.${system} or (throw "Unsupported system: ${system}");
```
