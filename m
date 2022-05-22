From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 22 May 2022 16:06:17 +0000
Message-ID: <173949.rc878893010@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r878893010
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -312,6 +312,34 @@ runTests {
>      expected = true;
>    };
>  
> +  testToInt = testAllTrue [

Perhaps add two tests which `toInt` fails to parse. For example, an empty string and a number with spaces between
- ""
- "123  123"
- " 0 123 "

Edit: Now that I think of it, I don't even know if it is possible to perform such a test since it throws an error
