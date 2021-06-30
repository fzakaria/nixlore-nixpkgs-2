From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pufferpanel: init at 2.2.0
Date: Wed, 30 Jun 2021 21:33:54 +0000
Message-ID: <128243.rc661826345@nixpkgs.nixlore.dev>
In-Reply-To: <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev> <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243#discussion_r661826345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # with all the proper node_modules populated. To work around this,
> +  # we just download the built frontend and package that.
> +  frontend = fetchzip
> +    {
> +      url = "https://github.com/PufferPanel/PufferPanel/releases/download/v${version}/pufferpanel_${version}_linux_arm64.zip";
> +      sha256 = "0phbf4asr0dns7if84crx05kfgr44yaxrbsbihdywbhh2mb16052";
> +      stripRoot = false;
> +    } + "/www";

```suggestion
  frontend = fetchzip {
    url = "https://github.com/PufferPanel/PufferPanel/releases/download/v${version}/pufferpanel_${version}_linux_arm64.zip";
    sha256 = "0phbf4asr0dns7if84crx05kfgr44yaxrbsbihdywbhh2mb16052";
    stripRoot = false;
  } + "/www";
```
