From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Mon, 27 Jun 2022 08:57:44 +0000
Message-ID: <176146.c1167076235@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1167076235
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons unknown (to me), I'm getting this:
```
error: builder for '/nix/store/ajymzc86n3gqanmcj2kiwqra49r825g5-lazy-options.json.drv' failed with exit code 1;                                                                                                  last 10 log lines:                                                                                                                                                                                        >                                                                                                                                                                                                  
       >           252|         type = nullOr str; 
       >           253|         description = mdDoc ''
       >              |         ^
       >           254|           Address to listen on. Listen on `0.0.0.0`/`::`
       > Cacheable portion of option doc build failed.   
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
```

If I drop all the `mdDoc` references from `nixos/modules/services/networking/mosquitto.nix`, I can use `nixos-rebuild` again.
