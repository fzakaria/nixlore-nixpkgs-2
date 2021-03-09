From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nose-timer: 1.0.0 -> 1.0.1, python3Packages.parameterized: 0.7.5 -> 0.8.1
Date: Tue, 09 Mar 2021 17:03:42 +0000
Message-ID: <115524.rc590554017@nixpkgs.nixlore.dev>
In-Reply-To: <115524.rc590515156@nixpkgs.nixlore.dev>
References: <115524@nixpkgs.nixlore.dev> <115524.rc590515156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115524#discussion_r590554017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-timer/default.nix b/pkgs/development/python-modules/nose-timer/default.nix
> @@ -1,20 +1,39 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ nose ];
>  
> +  checkInputs = [
> +    mock
> +    parameterized
> +    pytestCheckHook

Using `nosetests` now.

Strangely enough this change requires `nose` to be part of `checkInputs` otherwise `nosetests` is not found even if `nose` is mentioned in `propagatedBuildInputs` already.
