From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Sun, 31 Jan 2021 18:59:22 +0000
Message-ID: <110823.rc567468600@nixpkgs.nixlore.dev>
In-Reply-To: <110823.rc567465809@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev> <110823.rc567465809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#discussion_r567468600
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -7,23 +7,27 @@
> [...]
> +    sha256 = "1v6jbnasz2ilcafs6qyl6na4a8cxy2lgwr0hqsja6d846rfqa8ad";
>    };
>  
>    propagatedBuildInputs = [ requests ];
>  
>    disabled = pythonOlder "3.8";
>  
> +  doCheck = false;

I don't understand this @SuperSandro2000 . Obviously you have put a lot of thought into this, so there must be something I'm missing. In my mind, in every scenario I can think of it is better to have the checks turned on. Can you elaborate why we want them off?

Here's the scenarios I'm thinking of:

* The next version has no tests - Both `doCheck=true` and `false` are fine
* The next version has tests and they would succeed
  * `doCheck=true` performs the tests, which is good
  * `doCheck=false` does not perform the tests, which is ok but not best
* The next version has tests and they would fail because there is an actual bug
  * `doCheck=true` performs the tests and fails, forcing investigation which is good
  * `doCheck=false` does not perform the tests, buggy version is released, which is bad
* The next version has tests and they would fail because there is a problem with the way we perform the tests
  * `doCheck=true` performs the tests and fails, forcing investigation into why our infrastructure does not perform tests correcty, which is overall a good thing. In this instance, cutting a new issue to fix the infrastructure and switching to `doCheck=false` until it is fixed would be fine
  * `doCheck=false` does not perform the tests, problem in infrastructure is not discovered, which is ok but not ideal
