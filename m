From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 19:29:18 +0000
Message-ID: <190682.rc967694042@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967686462@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967686462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967694042
X-GitHub-Login: abathur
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

It seems like the justification for this is below:

```
   # LD keeps its source code in a 'src' subfolder. Note the 'sourceRoot' is
   # relative to the tmp build directory nix creates so we need the predictable
   # 'name' set above.
   sourceRoot = "${pname}/src";
```

What's the more-correct pattern for getting the right sourceRoot? I see some packages using `sourceRoot = "source/src";`
