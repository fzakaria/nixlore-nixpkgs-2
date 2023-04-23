From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Sun, 23 Apr 2023 12:13:14 +0000
Message-ID: <227759.c1519053061@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-1519053061
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to pull: https://github.com/openresty/lua-resty-core & https://github.com/openresty/lua-resty-lrucache as per the prereqs.

```nix
{
 httpConfig = let
      lua-resty-core =  pkgs.fetchFromGitHub {
        owner = "openresty";
        repo = "lua-resty-core";
        rev = "c48e90a8fc9d974d8a6a369e031940cedf473789";
        sha256 = "obwyxHSot1Lb2c1dNqJor3inPou+UIBrqldbkNBCQQk=";
      };
      in
      ''
      lua_package_path "${lua-resty-core}/lib/?.lua;;";
      init_by_lua_block {
        require "resty.core"
        collectgarbage("collect")
      }
      include /etc/nginx-rtmp/http.conf;
      '';
}
```

I have this and it's complaining about lrucache missing, so I guess that's on the right track.
