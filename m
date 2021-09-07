From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Tue, 07 Sep 2021 14:05:15 +0000
Message-ID: <115328.c914335485@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-914335485
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's a few anti-patterns in here.

#### interpolation of specific options inside a big blog of text

This is then written out to a text file. It makes it *super* cumbersome to override things.

I suggest you do this instead:

1. drop the named options that are referenced at https://github.com/NixOS/nixpkgs/pull/115328/files#diff-a8637dc081461d7699922f4e1773c4bc656bfc77e856e8173502c6bab33c88c6R49-R66 
2. introduce a settings option of type attrs
3. define a set of defaults in an attribute set like:
   ```
   defaults = {
    default_lang = "auto";
    autocomplete = "default on";
    extra_login_security = true;
    owned_only = false;
   }; # and the rest of course
   ```
4. Then do a `recursiveUpdate` on the defaults and cfg.settings and then write that out to your phpConfig with type conversions.

This way if somebody wants to override any one setting, that becomes trivially possible through cfg.settings

A module option that exists to simply set a single value that is only used once doesn't really belong.


#### with lib;

Please don't pull in the entire lib with `with lib;`. Be specific `inherit (lib) mkDefault mkOption types;` etc and just pull in what you need.


#### hardcoded packages

You set `phpPackage = pkgs.php74;` which again makes things not ideal if
somebody wants to override for reasons you and I don't know. I mean, they can through
`services.phpfpm.pools.phppgadmin.phpPackage = mkForce pkgs.php80` or whatever
but still.

By default the pool will use the php package used for phpfpm so if instead it's
because phppgadmin *needs* 7.4 or later, set up an assertion instead that checks that the
correct version requirements are satisfied. Don't mandate what other people should use if it doesn't matter.

#### no mkForce in modules

That is solely for end-users.
