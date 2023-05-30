From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Tue, 30 May 2023 15:50:54 +0000
Message-ID: <227759.c1568677611@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-1568677611
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had an error in this, `httpConfig` should have been `commonHttpConfig`
```nix
{
commonHttpConfig =                                                                         
  let                                                                                
    lua-resty-core = pkgs.fetchFromGitHub {                                          
      owner = "openresty";                                                           
      repo = "lua-resty-core";                                                       
      rev = "v0.1.24";                                                               
      sha256 = "sha256-obwyxHSot1Lb2c1dNqJor3inPou+UIBrqldbkNBCQQk=";                
    };                                                                               
    lua-resty-lrucache = pkgs.fetchFromGitHub {                                      
      owner = "openresty";                                                           
      repo = "lua-resty-lrucache";                                                   
      rev = "v0.13";                                                                 
      sha256 = "sha256-4bb5o8QWNm6EtX8xC7euv8scZrZdOdKOpBdu4sWegU4=";                
    };                                                                               
  in                                                                                 
  ''
    lua_package_path "${lua-resty-core}/lib/?.lua;${lua-resty-lrucache}/lib/?.lua;;";                                                           
  '';
}                                                                       
```

worked for me
