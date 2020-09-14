From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Mon, 14 Sep 2020 13:54:32 +0000
Message-ID: <97133.rc487938852@nixpkgs.nixlore.dev>
In-Reply-To: <97133.patch.05e4d371ef5c@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev> <97133.patch.05e4d371ef5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#discussion_r487938852
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -474,6 +474,17 @@ runTests {
> [...]
> +  testToPrettyMultiline = {
> +    expr = mapAttrs (const (generators.toPretty { multiline = true; })) rec {
> +      list = [ 3 4 [ false ] ];
> +      attrs = { foo = null; bar.foo = "baz"; };
> +    };
> +    expected = rec {
> +      list = "[\n  3\n  4\n  [\n    false\n  ]\n]";
> +      attrs = "{\n  bar = {\n    foo = \"baz\";\n  };\n  foo = null;\n}";

nit: multiline strings here
