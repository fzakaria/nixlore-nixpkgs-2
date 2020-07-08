From: "causal-agent" <causal-agent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: 1.1 -> 1.3p1
Date: Wed, 08 Jul 2020 20:22:38 +0000
Message-ID: <92726.rc451803625@nixpkgs.nixlore.dev>
In-Reply-To: <92726.patch.81956d3859ec@nixpkgs.nixlore.dev>
References: <92726@nixpkgs.nixlore.dev> <92726.patch.81956d3859ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92726#discussion_r451803625
X-GitHub-Login: causal-agent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
> @@ -1,23 +1,20 @@
> [...]
> -
> -  configurePhase = "ln -s Linux.mk config.mk";
> +  buildInputs = [ libressl pkg-config ];
>  
>    buildFlags = [ "all" ];
>  
>    makeFlags = [
>      "PREFIX=$(out)"

Might be preferable to now set `DESTDIR` and `PREFIX` separately, although it doesn't matter to pounce.
