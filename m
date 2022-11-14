From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Mon, 14 Nov 2022 12:14:28 +0000
Message-ID: <193682.rc1021448852@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975407@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1021448852
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +
> +  postInstall = ''
> +    install -m 644 -D -t $out/share/doc LICENSE
> +  '';
> +

How about

```
postInstall = ''
    install -m 644 -Dt $out/share/doc/marksman/ LICENSE
'';
```

instead then? At least on my system a few packages seem to already be placing license files along with documentation there, and this matches what other distros do.
