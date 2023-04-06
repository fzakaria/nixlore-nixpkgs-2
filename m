From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Thu, 06 Apr 2023 05:23:00 +0000
Message-ID: <195082.rc1159294838@nixpkgs.nixlore.dev>
In-Reply-To: <195082@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r1159294838
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,284 @@
> [...]
> +    assemble = extract: init: plus: rs:
> +      let
> +        doit = rs:
> +          if length rs == 0 then init
> +          else (plus (extract (head rs)) (doit (tail rs)));
> +      in
> +        doit rs;
> +    assembleString = assemble (_:_) "" (x: y: x + y);

you can use lib.id and builtins.add here (of course this is just a small nitpick that doesn't affect much)
