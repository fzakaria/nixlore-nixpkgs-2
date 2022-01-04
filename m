From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Tue, 04 Jan 2022 20:17:48 +0000
Message-ID: <147690.rc778361978@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.86e2880d1146@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.86e2880d1146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r778361978
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/concat-test.nix b/pkgs/build-support/trivial-builders/test/concat-test.nix
> @@ -0,0 +1,11 @@
> [...]
> +let
> +  stri = writeText "pathToTest";
> +  txt1 = stri "abc";
> +  txt2 = stri hello;
> +  res = concatText "textToTest" [ txt1 txt2 ];
> +in
> +runCommand "test-concatPaths" { } ''
> +  diff -U3 <(cat ${txt1} ${txt2}) ${res}

Please add a test case for the empty list.
