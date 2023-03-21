From: "vaci" <vaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron: init at 1.40.0
Date: Tue, 21 Mar 2023 10:28:54 +0000
Message-ID: <191663.rc1143169138@nixpkgs.nixlore.dev>
In-Reply-To: <191663.rc1142806468@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev> <191663.rc1142806468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663#discussion_r1143169138
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +  inherit pname src version;
> +
> +  nativeBuildInputs = [
> +    glib
> +    gradle
> +    jdk11
> +    makeWrapper

glib was included in error, removing (it was left over from our in-house derivation which also builds the c libraries).

I'm not sure of the best practice for including jdk11 - do runtime paths normally refer to pkgs.jdk11, or pkgs.jre? 

An alternative approach might be to just pull the maven binary packages from Maven Central. I see that a number of packages in javaModules are packaged as such...
