From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 05 Nov 2021 19:50:31 +0000
Message-ID: <144772.rc743937610@nixpkgs.nixlore.dev>
In-Reply-To: <144772.r799271553@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.r799271553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r743937610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/core.nix b/pkgs/development/embedded/arduino/arduino-core/core.nix
> @@ -0,0 +1,248 @@
> [...]
> +    url = "https://downloads.arduino.cc/arduino-${version}-${teensy_architecture}.tar.xz";
> +    sha256 =
> +      {
> +        linux64 = "sha256-VK+Skl2xjqPWYEEKt1CCLwBZRxoyRfYQ3/60Byen9po=";
> +        linux32 = "sha256-fjqV4avddmWAdFqMuUNUcDguxv3SI45m5QHFiWP8EKE=";
> +        linuxarm = "sha256-Br8vUN7njI7VCH+ZvUh44l8LcgW+61+Q0x2AiXxIhTM=";
> +        linuxaarch64 = "sha256-bOizBUUuyINg0/EqEatBq9lECT97JXxKbesCGyCA3YQ=";
> +      }.${teensy_architecture} or (throw "No arduino binaries for ${teensy_architecture}");

```suggestion
    sha256 = {
      linux64 = "sha256-VK+Skl2xjqPWYEEKt1CCLwBZRxoyRfYQ3/60Byen9po=";
      linux32 = "sha256-fjqV4avddmWAdFqMuUNUcDguxv3SI45m5QHFiWP8EKE=";
      linuxarm = "sha256-Br8vUN7njI7VCH+ZvUh44l8LcgW+61+Q0x2AiXxIhTM=";
      linuxaarch64 = "sha256-bOizBUUuyINg0/EqEatBq9lECT97JXxKbesCGyCA3YQ=";
    }.${teensy_architecture} or (throw "No arduino binaries for ${teensy_architecture}");
```
