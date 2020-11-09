From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Mon, 09 Nov 2020 11:06:33 +0000
Message-ID: <101893.rc519726089@nixpkgs.nixlore.dev>
In-Reply-To: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r519726089
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # executing firefox in Xvfb so have a somewhat 'heavy' dependency tree.
> +  #
> +  # After EyeWitness finishes processing, firefox and Xvfb are terminated.
> +  propagatedBuildInputs = [
> +    firefox
> +    geckodriver
> +    xorg.xorgserver
> +    python37

I am not sure what the best approach here is. Usually I just pass a single `python` script into these expressions. That one python version is generated via `python3.withPackages (p: [ p.netaddr p.selenium … ] )`.

- We should probably avoid hard coding python version 3.7 if we can. Just using python 3 should be sufficient.
- Why did you add `pip` as dependency? Does it try to install packages during runtime?
