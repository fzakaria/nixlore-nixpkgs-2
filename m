From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: fix nix-env version parsing
Date: Sat, 30 Apr 2022 17:42:23 +0000
Message-ID: <170967.rc862380307@nixpkgs.nixlore.dev>
In-Reply-To: <170967.patch.44d939d1c98e@nixpkgs.nixlore.dev>
References: <170967@nixpkgs.nixlore.dev> <170967.patch.44d939d1c98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170967#discussion_r862380307
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -35,7 +34,7 @@ appimageTools.wrapType2 rec {
>  
>    extraInstallCommands = ''
>      # Strip version from binary name.
> -    mv $out/bin/${name} $out/bin/${pname}
> +    mv $out/bin/${pname}-${version}-binary $out/bin/${pname}

```suggestion
    mv $out/bin/${pname}-${version} $out/bin/${pname}
```
