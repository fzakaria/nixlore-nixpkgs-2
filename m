From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Mon, 23 May 2022 07:44:49 +0000
Message-ID: <173949.rc879121324@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r879121324
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -312,6 +312,49 @@ runTests {
> [...]
> +    (0 == toInt "000000 ")
> +    (0 == toInt " 000000 ")
> +  ];
> +
> +  #testToIntFailsOnEmptyString = {
> +  #  expr = builtins.tryEval (toInt "");
> +  #  expected = { success = false; value = false; };
> +  #};

This is the commented out test. If uncommented, it causes errors to escape the tryEval.
