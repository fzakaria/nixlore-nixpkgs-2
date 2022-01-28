From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: inti at 0.7.10
Date: Fri, 28 Jan 2022 17:48:18 +0000
Message-ID: <154304.rc794723338@nixpkgs.nixlore.dev>
In-Reply-To: <154304.r866474295@nixpkgs.nixlore.dev>
References: <154304@nixpkgs.nixlore.dev> <154304.r866474295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154304#discussion_r794723338
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gitmux/default.nix b/pkgs/applications/misc/gitmux/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/gitmux --help > /dev/null
> +
> +    runHook postInstallCheck
> +  '';

```suggestion
  prePatch = ''
    substituteInPlace gitmux.go --replace '<<development version>>' "${version}"
  '';

  passthru.tests.version =
    testVersion {
      package = gitmux;
      command = "gitmux -V";
    };
```
