From: "leijurv" <leijurv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Wed, 25 Mar 2026 00:29:19 +0000
Message-ID: <227759.c4122322597@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-4122322597
X-GitHub-Login: leijurv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I do to work around this

```
  services.nginx.package = (pkgs.nginx.override {
    modules = with pkgs.nginxModules; [ lua dav moreheaders develkit ];
  });
  services.nginx.appendHttpConfig = ''
    lua_package_path "${pkgs.luajitPackages.lua-resty-core}/lib/lua/5.1/?.lua;${pkgs.luajitPackages.lua-resty-lrucache}/lib/lua/5.1/?.lua;;";
  '';
```
