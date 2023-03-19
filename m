From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blink: init at 0.9.2
Date: Sun, 19 Mar 2023 17:42:17 +0000
Message-ID: <215404.rc1141429794@nixpkgs.nixlore.dev>
In-Reply-To: <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev> <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404#discussion_r1141429794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/blink/default.nix b/pkgs/development/tools/blink/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  checkPhase = ''
> +          runHook preCheck
> +          # The library author suggested this test as a fast one but very thorough.
> +          # Right now they depend on downloading binaries and that is why it is commented out.
> +          #make o//third_party/cosmo/2/intrin_test.com.ok
> +          runHook postCheck

```suggestion
    runHook preCheck

    # The library author suggested this test as a fast one but very thorough.
    make o//third_party/cosmo/2/intrin_test.com.ok

    runHook postCheck
```
