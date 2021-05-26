From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Wed, 26 May 2021 01:10:40 +0000
Message-ID: <124427.rc639333729@nixpkgs.nixlore.dev>
In-Reply-To: <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r639333729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,53 +1,65 @@
> [...]
> -    startupNotify = null;
> +  # The `.so` files provided by these two jars aren't detected by RuneLite for some reason, so we have to provide them manually
> +  jogl = pkgs.fetchurl {
> +    url = "https://repo.runelite.net/net/runelite/jogl/jogl-all/2.4.0-rc-20200429/jogl-all-2.4.0-rc-20200429-natives-linux-amd64.jar";
> +    sha256 = "S60qxyWY9RfyhLFygn/OxZFWnc8qVRtTFdWMbdu+2U0=";
> +  };
> +  gluegen = pkgs.fetchurl {
> +    url = "https://repo.runelite.net/net/runelite/gluegen/gluegen-rt/2.4.0-rc-20200429/gluegen-rt-2.4.0-rc-20200429-natives-linux-amd64.jar";

```suggestion
  jogl = fetchurl {
    url = "https://repo.runelite.net/net/runelite/jogl/jogl-all/2.4.0-rc-20200429/jogl-all-2.4.0-rc-20200429-natives-linux-amd64.jar";
    sha256 = "S60qxyWY9RfyhLFygn/OxZFWnc8qVRtTFdWMbdu+2U0=";
  };
  gluegen = fetchurl {
    url = "https://repo.runelite.net/net/runelite/gluegen/gluegen-rt/2.4.0-rc-20200429/gluegen-rt-2.4.0-rc-20200429-natives-linux-amd64.jar";
```
