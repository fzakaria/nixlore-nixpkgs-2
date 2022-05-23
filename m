From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Mon, 23 May 2022 07:20:36 +0000
Message-ID: <173949.rc879100864@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878893010@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878893010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r879100864
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -312,6 +312,34 @@ runTests {
>      expected = true;
>    };
>  
> +  testToInt = testAllTrue [

~~I think I've found another bug while working on this. It looks like some errors escape `builtins.tryEval` while others do not. I'll be kicking out a new issue to deal with this and I'll probably be blocking this PR until that issue is resolved.~~
