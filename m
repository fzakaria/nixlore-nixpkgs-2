From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Fri, 06 May 2022 16:41:14 +0000
Message-ID: <132420.rc866998695@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r866998695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +in appimageTools.wrapType2 {
> +  inherit pname src name;
> +
> +  extraPkgs = pkgs: with pkgs; [ polkit udev ];
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}

```suggestion
    mv $out/bin/${pname}-${version} $out/bin/${pname}
```
