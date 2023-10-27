From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 27 Oct 2023 19:50:48 +0000
Message-ID: <260580.rc1374987544@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1374842330@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1374842330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1374987544
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,29 @@
> [...]
> +buildFHSEnv
> +{
> +  name = unwrapped.name;
> +  meta = unwrapped.meta;
> +
> +  targetPkgs = p: with p;
> +    [
> +      (p.callPackage ./unwrapped.nix { })

I assumed it was defined as a lambda for cross-compilation / future-compatibility reasons. Since `pkgs` is provided as an argument, I thought I had to use the supplied `pkgs` argument's `callPackage` instead. In general `targetPkgs` being a function is confusing.
