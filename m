From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hydras & Co. 0.6 release.
Date: Sat, 19 Feb 2022 21:02:12 +0000
Message-ID: <160479.rc810537236@nixpkgs.nixlore.dev>
In-Reply-To: <160479.patch.c28bb9afdcac@nixpkgs.nixlore.dev>
References: <160479@nixpkgs.nixlore.dev> <160479.patch.c28bb9afdcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160479#discussion_r810537236
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/LibHyps/default.nix b/pkgs/development/coq-modules/LibHyps/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  owner = "Matafou";
> +  inherit version;
> +  defaultVersion = if (versions.range "8.11" "8.15") coq.version then "2.0.4.1" else null;
> +  release = {
> +    "2.0.4.1".sha256 = "09p89701zhrfdmqlpxw3mziw8yylj1w1skb4b0xpbdwd1vsn4k3h";
> +  };
> +
> +  configurePhase = "./configure.sh";

```suggestion
  configureScript = "./configure.sh";
```

That way, the `preConfigure` and `postConfigure` hooks are not ignored.
