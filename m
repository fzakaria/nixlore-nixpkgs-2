From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vmTools/test: fix
Date: Fri, 31 Dec 2021 15:48:20 +0000
Message-ID: <152458.rc777025706@nixpkgs.nixlore.dev>
In-Reply-To: <152458.patch.d6fee2a44a6d@nixpkgs.nixlore.dev>
References: <152458@nixpkgs.nixlore.dev> <152458.patch.d6fee2a44a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152458#discussion_r777025706
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
> @@ -9,20 +9,23 @@ with vmTools;
>  
>    buildHelloInVM = runInLinuxVM hello;
>  
> -  buildPanInVM = runInLinuxVM pan;
> +  buildPcmanrmInVM = runInLinuxVM (pcmanfm.overrideAttrs (old: {

Pan would still go oom on 64 core machines, so I just replaced it with a faster build.
