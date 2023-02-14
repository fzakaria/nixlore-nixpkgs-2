From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 14 Feb 2023 17:22:27 +0000
Message-ID: <175000.rc1106129189@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1106129189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --prefix PATH : "${lib.makeBinPath [ util-linux gnugrep coreutils ]}" \
> +      --set JAVA_HOME "${jre_headless}"
> +
> +    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion
  passthru.tests = {
    inherit (nixosTests) opensearch;
  }:
```

This links the package to the nixos test, which will be run by ofborg when the package gets updated. Should go into the `nixos/tests/opensearch` commit.
