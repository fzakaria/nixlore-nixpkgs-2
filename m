From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Mon, 06 Feb 2023 00:18:29 +0000
Message-ID: <214196.rc1096838984@nixpkgs.nixlore.dev>
In-Reply-To: <214196.rc1094710357@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev> <214196.rc1094710357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#discussion_r1096838984
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -310,6 +310,8 @@ in
>            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
>          ''}
>  
> +        EnableEscapeCommandline yes
> +

Don't so sure if these should be enabled per default... In previous versions it was enabled by default since these not anymore as far as I understood. It could be get disabled per default because of the vulnerability in pre 9.2 versions. And yes these should be an Option. 
The description:

ssh(1): add a new EnableEscapeCommandline ssh_config(5) option that controls whether the client-side ~C escape sequence that provides a command-line is available. Among other things, the ~C command-line could be used to add additional port-forwards at runtime. This option defaults to "no", disabling the ~C command-line that was previously enabled by default. Turning off the command-line allows platforms that support sandboxing of the ssh(1) client (currently only OpenBSD) to use a stricter default sandbox policy
