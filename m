From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird extendModules behaviour when used inside a submodule
Date: Fri, 15 Apr 2022 10:01:35 +0000
Message-ID: <168767.c1100010549@nixpkgs.nixlore.dev>
In-Reply-To: <168767@nixpkgs.nixlore.dev>
References: <168767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168767#issuecomment-1100010549
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. If we do `nix eval '.#lib.thing.config.sub.specialisation.value'`, we get:
> 
> ```
> error: The option `sub.specialisation.value' is used but not defined.
> ```

This is the part that's broken.
When I tried to turn this into a `lib/tests/modules.sh` test case, it worked as expected. More on that later.

It seems that this bug has warped your understanding of the `extendModules` feature. It is supposed to include all configuration.

Observations so far

 - putting the  `evalModules` `modules` in separate files fixes `sub.specialisation.value`
 - putting the two `evalModules` `modules` in the `imports` of a single module does not fix the problem
 - putting the two `evalModules` `modules` in the `imports` in flipped order does not fix the problem
 - putting the two `evalModules` `modules` in the `imports` and `_file = "x"` to one of the modules does fix the problem
 - putting `_file = "x"` in the submodule fixes the problem 

Probably cause: some anonymous module is not assigned a unique key and is lost in `imports` closure resolution, which simultaneously deduplicates multiply imported modules.
