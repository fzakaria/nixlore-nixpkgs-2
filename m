From: "paperluigis" <paperluigis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Fri, 05 Jun 2026 07:55:59 +0000
Message-ID: <227759.c4629381011@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-4629381011
X-GitHub-Login: paperluigis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my configuration looks something like this (didn't really feel like using openresty itself):
```nix
let
  system = pkgs.stdenv.hostPlatform.system;
  luajitNginxWithPackages =
    (pkgs.luajit_openresty.override {
      packageOverrides = inputs.self.packages.${system}.luaPackagesOverride; # self: super: { lua-resty-template = <…>; }
    }).withPackages(packages: with packages; [
      lua-resty-core
      lua-resty-template
      cjson
      luafilesystem
    ]);
in
{
  services.nginx = {
    enable = true;
    additionalModules = with pkgs.nginxModules; [ (lua // { inputs = [ luajitNginxWithPackages ]; }) ];
    appendHttpConfig = ''
      lua_package_path "${luajitNginxWithPackages}/lib/lua/5.1/?.lua;;";
      lua_package_cpath "${luajitNginxWithPackages}/lib/lua/5.1/?.so;;";
    '';
    # ...
  };
}
```
