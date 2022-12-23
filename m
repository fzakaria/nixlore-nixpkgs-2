From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Fri, 23 Dec 2022 19:42:18 +0000
Message-ID: <206742.rc1056623231@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1054357876@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1054357876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1056623231
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
> @@ -10,6 +10,7 @@
>  , nativeBuildInputs ? []
>  , propagatedBuildInputs ? []
>  , checkInputs ? []
> +, nativeCheckInputs ? []

it is used line 53. The existing code for checkInputs is weird, and I mimick it. Note that putting checkInputs into installCheckInputs is not unheard of, python package transparently move the checkPhase to installCheck.
