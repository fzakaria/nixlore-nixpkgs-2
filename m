From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Fri, 13 Jan 2023 17:17:34 +0000
Message-ID: <208887.rc1069725706@nixpkgs.nixlore.dev>
In-Reply-To: <208887.rc1069187322@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.rc1069187322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1069725706
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,47 @@ let
>  
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /* Append a subpath string to an absolute path value, the result is an absolute path value.
> +
> +    Like `path + ("/" + string)` but safer, because it errors for potentially unexpected results.
> +    More specifically, it checks that the first argument is a path value,

I called it "path value" because "path" is a very ambiguous term. With "value" it becomes much clearer that this is a Nix type. But I guess if we link to it that takes care of it too.
