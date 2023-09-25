From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-unit-testing: init at 0.2.4
Date: Mon, 25 Sep 2023 10:23:00 +0000
Message-ID: <257083.rc1335691474@nixpkgs.nixlore.dev>
In-Reply-To: <257083.patch.9d3b77c43d70@nixpkgs.nixlore.dev>
References: <257083@nixpkgs.nixlore.dev> <257083.patch.9d3b77c43d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257083#discussion_r1335691474
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-unit-testing/package.nix b/pkgs/by-name/se/serial-unit-testing/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "serial-unit-testing";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "markatk";
> +    repo = "serial-unit-testing";
> +    rev = version;

I get 
```
error: builder for '/nix/store/c7bwdlzig3kq0m1qlgxvxdivqqig2rgp-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/markatk/serial-unit-testing/archive/0.2.4.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/c7bwdlzig3kq0m1qlgxvxdivqqig2rgp-source.drv'.
error: 1 dependencies of derivation '/nix/store/j8ysbkvc9g6gji5bmp8a5550zdzq8rjw-serial-unit-testing-0.2.4.drv' failed to build
```

You probably need to use `rev = "v${version}";`
