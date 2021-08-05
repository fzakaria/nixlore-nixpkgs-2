From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: init at 0.4
Date: Thu, 05 Aug 2021 10:53:33 +0000
Message-ID: <131092.rc683346246@nixpkgs.nixlore.dev>
In-Reply-To: <131092.patch.9c3db2879202@nixpkgs.nixlore.dev>
References: <131092@nixpkgs.nixlore.dev> <131092.patch.9c3db2879202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131092#discussion_r683346246
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnschef/default.nix b/pkgs/tools/networking/dnschef/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  format = "other";
> +  installPhase = ''
> +    install -D ./dnschef.py $out/bin/dnschef
> +  '';
> +
> +  propagatedBuildInputs = [ python3Packages.dnslib ];

```suggestion
  propagatedBuildInputs = [ dnslib ];
```

`python3Packages.callPackage` can provide this directly.

Note that without `python3Packages.callPackage`, `dnslib` produces an error because it is not in Nixpkgs' global top level, but you didn't use it in the function body so laziness prevented that error. (Although I suspect you may have encountered it while iterating?)
