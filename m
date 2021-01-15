From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scponly: init at 4.8
Date: Fri, 15 Jan 2021 14:34:57 +0000
Message-ID: <109452.rc558346020@nixpkgs.nixlore.dev>
In-Reply-To: <109452.patch.cd0fa5ae4865@nixpkgs.nixlore.dev>
References: <109452@nixpkgs.nixlore.dev> <109452.patch.cd0fa5ae4865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109452#discussion_r558346020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/scponly/default.nix b/pkgs/shells/scponly/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # rsync could also be optionally enabled
> +  configureFlags = [ "--enable-winscp-compat" ];
> +  postInstall = if debugLevel > 0 then
> +    "mkdir -p $out/etc/scponly && echo ${
> +      toString debugLevel
> +    } > $out/etc/scponly/debuglevel"
> +  else
> +    null;

```suggestion
  buildInputs = [ openssh ];

  # Add path to sftp-server so configure finds it
  preConfigure = "export PATH=$PATH:${openssh}/libexec";

  # chroot doesn't seem to work, so not enabling
  # rsync could also be optionally enabled
  configureFlags = [ "--enable-winscp-compat" ];

  postInstall = lib.optionalString (debugLevel > 0) ''
    mkdir -p $out/etc/scponly && echo ${
      toString debugLevel
    } > $out/etc/scponly/debuglevel
  '';
```
