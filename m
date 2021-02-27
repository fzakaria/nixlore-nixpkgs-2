From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix full builds by referring to the correct interpreter (fixes #114475)
Date: Sat, 27 Feb 2021 08:01:31 +0000
Message-ID: <114538.rc584086256@nixpkgs.nixlore.dev>
In-Reply-To: <114538.patch.f507dd55be59@nixpkgs.nixlore.dev>
References: <114538@nixpkgs.nixlore.dev> <114538.patch.f507dd55be59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114538#discussion_r584086256
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -191,6 +191,7 @@ in {
>    # Minimal versions of Python (built without optional dependencies)
>    python3Minimal = (python38.override {
>      self = python3Minimal;
> +    pythonAttr = "python3Minimal";

this one is actually unused as its used "only" for bootstrapping
