From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Wed, 10 Dec 2025 15:18:17 +0000
Message-ID: <227759.c3637592180@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-3637592180
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: This is a more compact version of the hotfix:

```nix
      commonHttpConfig = ''
        lua_package_path "${pkgs.openresty}/lualib/?.lua;;";
      '';
```

In addition, one could just set `services.nginx.package = pkgs.openresty`.
