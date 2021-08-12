From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] profetch: init at 0.1.6
Date: Thu, 12 Aug 2021 22:17:28 +0000
Message-ID: <133616.rc688121183@nixpkgs.nixlore.dev>
In-Reply-To: <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev> <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616#discussion_r688121183
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildPhase = ''
> +    gplc profetch.pl --no-top-level            \
> +                     --no-debugger --no-fd-lib \
> +                     --no-fd-lib-warn --min-size -o profetch
> +  '';
> +
> +  installPhase = ''

```suggestion
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
```
