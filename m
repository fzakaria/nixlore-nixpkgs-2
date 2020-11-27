From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add support for x86_64-darwin
Date: Fri, 27 Nov 2020 01:36:44 +0000
Message-ID: <101262.rc531313803@nixpkgs.nixlore.dev>
In-Reply-To: <101262.patch.f4ed4a324d09@nixpkgs.nixlore.dev>
References: <101262@nixpkgs.nixlore.dev> <101262.patch.f4ed4a324d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101262#discussion_r531313803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -1,29 +1,46 @@
> [...]
> +  '';
>  
> -  installPhase =
> +  installPhase = if stdenv.isDarwin then ''
> +    ./install -i $out -b $out/bin/${pname}
> +    addToSearchPath _PATH $out/bin
> +  '' else
>      "install -m755 -D usr/local/sessionmanagerplugin/bin/session-manager-plugin $out/bin/session-manager-plugin";

```suggestion
  '' else ''
    install -m755 -D usr/local/sessionmanagerplugin/bin/session-manager-plugin $out/bin/session-manager-plugin
  '';
```
