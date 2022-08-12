From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: init at 1.2.0
Date: Fri, 12 Aug 2022 04:44:36 +0000
Message-ID: <186184.rc944109160@nixpkgs.nixlore.dev>
In-Reply-To: <186184.patch.b6a68f8f42c4@nixpkgs.nixlore.dev>
References: <186184@nixpkgs.nixlore.dev> <186184.patch.b6a68f8f42c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186184#discussion_r944109160
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  disabledTestPaths = [
> +    # Very time-consuming and some tests fails (performance-related?)
> +    "tests/integration/test_main.py"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    platforms = platforms.linux;
```
```
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-memray-1.2.0.drv-0/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 225, in <module>
       >     raise RuntimeError("memray only supports Linux platforms")
       > RuntimeError: memray only supports Linux platforms
```
