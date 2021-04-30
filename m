From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 23:00:45 +0000
Message-ID: <121226.rc624278431@nixpkgs.nixlore.dev>
In-Reply-To: <121226.rc623700661@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.rc623700661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r624278431
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7530,10 +7530,16 @@ in
>  
>    philter = callPackage ../tools/networking/philter { };
>  
> +  phoc = callPackage ../applications/misc/phoc {
> +    wlroots = wlroots_0_12;

As I understand it, parameters to callPackage are preferred when it's a previous version that's being used not as a strict requirement, but because things won't work for the time being.

E.g. python2/python3 are arguments in the derivation's file. Not `python = python2`. So here this is the right way to deal with the problem.
