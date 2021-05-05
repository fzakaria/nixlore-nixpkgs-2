From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Wed, 05 May 2021 02:19:07 +0000
Message-ID: <121758.rc626217348@nixpkgs.nixlore.dev>
In-Reply-To: <121758.rc626212251@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.rc626212251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r626217348
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
> @@ -63,6 +63,9 @@ buildGoPackage rec {
>      substituteInPlace agent/session/shell/shell_unix.go \
>          --replace '"script"' '"${util-linux}/bin/script"'
>  
> +    substituteInPlace agent/appconfig/constants_unix.go \
> +        --replace '"/etc/amazon/ssm/"' 'os.Getenv("SSM_AGENT_ETC") + "/"'

I went with an ENV var in case someone wanted to override the location with their own configuration file. Is there another way to preserve that functionality? I initially wanted to go the way you're suggesting
