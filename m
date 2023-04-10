From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 10 Apr 2023 15:35:37 +0000
Message-ID: <197547.rc1161825909@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158932358@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158932358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1161825909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +343,52 @@ rec {
>        };
>  
>        result = withWarnings {
> +        _type = "configuration";

This makes matching the type of {all configurations} harder. For example option docs generation should be able to match all of them.
In the status quo this is easy, as is writing a type checking function that checks both the type and the class.
I've picked "configuration" instead of "evaluation" because it matches the flake attribute conventions.
