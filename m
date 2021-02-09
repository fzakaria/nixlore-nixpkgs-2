From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Tue, 09 Feb 2021 00:16:30 +0000
Message-ID: <97972.rc572468767@nixpkgs.nixlore.dev>
In-Reply-To: <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev> <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#discussion_r572468767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +    "-Dgtk_doc=true"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
