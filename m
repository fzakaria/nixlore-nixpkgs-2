From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Oct 2022 09:53:02 +0000
Message-ID: <177272.rc992102941@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc991942758@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc991942758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r992102941
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -91,7 +91,7 @@ let
>    # works at run time.
>    runTest = script:
>      let
> -      name = script.name or (builtins.baseNameOf script);
> +      name = script.name or (builtins.unsafeDiscardStringContext (builtins.baseNameOf script));

I honestly have no idea. I just asked about the evaluation error in some Matrix channel and was told this incantation.
