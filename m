From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 19:30:41 +0000
Message-ID: <190682.rc967694195@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967686462@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967686462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967694195
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  version = "3.6.6";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-2TaFt+T9B5Df6KWRQcbhY1E1D6NISb0oqLgyX47f5lI=";
> +    name = pname;

I mentioned this in the comment on `sourceRoot` below, it's necessary to set the `name` explicitly to `pname` in order for the `sourceRoot` to be correct. When I delete just this line I get an error during build:
```
error: builder for '/nix/store/glgi1v6fkg90ip1y556p0aa3bqy8k7f7-ldmud-3.6.6.drv' failed with exit code 1;
       last 4 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/qn3lv2qnflkp0qsqsakwq2hzcsdmb8ds-source
       > source root is ldmud/src
       > chmod: cannot access 'ldmud/src': No such file or directory
```

Similarly not setting `sourceRoot` or using `sourceRoot = "src";` doesn't work in my testing.
