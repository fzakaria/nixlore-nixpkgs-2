From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Tue, 18 Oct 2022 13:23:51 +0000
Message-ID: <196144.rc998216715@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc997994608@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc997994608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r998216715
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";
>    };
>  
>    patches = [

Ah oops, yes, the patches.
I could not really find out why they were introduced.
The comment claims it "breaks the build". The PR #131691 "fmt 8.x releases doesn't supported by platform-tools". But I can not see that android-tools was broken before the patch was added? At least not in the normal environment?

@musfay @primeos maybe you can explain if/why using the system's fmt library is still needed?
