From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Sat, 21 Nov 2020 09:44:02 +0000
Message-ID: <101893.rc528175236@nixpkgs.nixlore.dev>
In-Reply-To: <101893.rc519726089@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.rc519726089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r528175236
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

This is still using python3.7 explicitly unless really required we should use python3 here.
