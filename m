From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 15 Oct 2023 22:41:37 +0000
Message-ID: <246115.c1763525016@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#issuecomment-1763525016
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a good cause to skip implementing the `pretty` output in this PR, if we want to not put any more pressure on @h7x4. 

It shouldn't be hard to implement later, in the [Rust serializer](https://github.com/NixOS/nixpkgs/pull/246115/files#diff-f4733f21a365ef644f6df0f092c36d41c848065dbcf63c444a83f637669eeda1R205). The (self-imposed!) deadline [is Oct 30](https://github.com/NixOS/nixpkgs/issues/258640).

Upon pulling & rebasing onto the latest nixos-unstable I was met with the `include_file` hash changing, ~~which I believe is probably a result of https://github.com/NixOS/nixpkgs/pull/244835...~~ I have updated these and pushed the rebased version, **the test passes.**
```diff
[libconfig] validation ok
installing
[…]
running tests
--- /nix/store/s9fpgmdz5zyabk4wh69vpky01qcdf2yg-expected.txt    1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/kj4x8rdxk27bxcshy6c7hn7r0d6nb4br-libconfig-test.cfg      1970-01-01 00:00:01.000000000 +0000
@@ -1,6 +1,6 @@
 array1d=[1, 5, 2];array2d=([1, 2], [2, 1]);list1d=(1, "mixed!", 5, 2);list2d=(1, (1, 1.2, "foo"), ("bar", 1.2, 1));nasty_string="\"@
 \\     ^*bf
 0\";'''$";nested={attrset={has={a={integer={value=100;};};};};};simple_top_level_attr="1.0";some_floaty=29.95;weirderTypes={
-@include "/nix/store/jcp2wambykcd4nrhd720zg5j1aygn6jh-libconfig-test-include"
+@include "/nix/store/dz01aq1prsxdh0sxj801q2jk97rng2zm-libconfig-test-include"
 array_of_ints=[0732, 0xa3, 1234];bigint=9223372036854775807;float=0.0012;hex=0x1fc3;list_of_weird_types=(3.141592654, 9223372036854775807, 0x1fc3, 027, 1.2e-32, 1.0);octal=027;pi=3.141592654;};
[…]
error: building '/nix/store/c9rhjk5vgwa0326hl9hv0p3c3a7cz86d-pkgs.formats.libconfig-test-comprehensive.drv' failed
```

Also, looking at how quickly #244835 got merged is dismaying when compared to this one, just one review with no nits and it didn't even pass through staging for any stray NixOS tests as far as I can see.

EDIT: I don't think #244835 is actually related anymore, it didn't replace trivial-builders. Oops.
