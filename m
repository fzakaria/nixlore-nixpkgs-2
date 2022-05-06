From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Fri, 06 May 2022 13:20:41 +0000
Message-ID: <132420.rc866822457@nixpkgs.nixlore.dev>
In-Reply-To: <132420.rc790349797@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.rc790349797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r866822457
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  appimageContents = appimageTools.extract {
> +    name = "${pname}-${version}";
> +    inherit src;
> +  };
> +in appimageTools.wrapType2 {
> +  inherit pname src name;

I added the version to the meta attributes of uhk-agent. Now I can set `version = uhk-agent.meta.version;` in uhk-udev-rules/default.nix.

Hope this this okay for your.
