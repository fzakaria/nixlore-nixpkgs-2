From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 11:13:50 +0000
Message-ID: <137133.rc705229270@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705229270
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin/ $out/.bin-wrapped
> +    mv lnxrouter $out/.bin-wrapped/lnxrouter
> +    makeWrapper $out/.bin-wrapped/lnxrouter $out/bin/lnxrouter --prefix PATH : ${binPath}
> +  '';
> +
> +  meta = let
> +      homepage = https://github.com/garywill/linux-router;

```suggestion
      homepage = "https://github.com/garywill/linux-router";
```
