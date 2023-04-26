From: "turlando" <turlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Wed, 26 Apr 2023 19:01:46 +0000
Message-ID: <227059.c1523905960@nixpkgs.nixlore.dev>
In-Reply-To: <227059@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#issuecomment-1523905960
X-GitHub-Login: turlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I managed to build the frontend.

As I mentioned in [the issue](https://github.com/NixOS/nixpkgs/issues/220774), [the problem](https://github.com/NixOS/nixpkgs/issues/223964) is that `buildNpmPackage` gets confused when in the `package-lock.json` file the same package occurs multiple times with different hash algorithms. Specifically the offender was the `path-exists` npm package.

Moreover I had to pass `--legacy-peer-deps` to npm for reasons I don't (want to) understand.

* `web.nix`
  ```nix
  { lib, pkgs, buildNpmPackage, fetchFromGitHub }:
  
  let
    buildNpmPackage' = buildNpmPackage.override { nodejs = pkgs.nodejs-18_x; };
    version = "0.17.5";
  
    src = fetchFromGitHub {
      owner = "slskd";
      repo = "slskd";
      rev = version;
      sha256 = "sha256-iIM29ZI3M9etbw4yzin+4f4cGHIt5qjIl7uzsTUCBc4=";
    };
  in
  buildNpmPackage' {
    pname = "slskd-web";
    version = version;
    src = "${src}/src/web";
    patches = [ ./package-lock.patch ];
    npmFlags = [ "--legacy-peer-deps" ];
    npmDepsHash = "sha256-vURi36ebdJQofhBlElIH5m6T1b8tsVGAzXCiDYUcSww=";
    installPhase = ''
      cp -r build $out
    '';
    meta = {
      license = lib.licenses.agpl3;
    };
  }
  ```

* `package-lock.patch`
  ```
  diff --git a/package-lock.json b/package-lock.json
  index 5a84fbe7..562051c7 100644
  --- a/package-lock.json
  +++ b/package-lock.json
  @@ -12425,7 +12425,7 @@
       "node_modules/pkg-up/node_modules/path-exists": {
         "version": "3.0.0",
         "resolved": "https://registry.npmjs.org/path-exists/-/path-exists-3.0.0.tgz",
  -      "integrity": "sha1-zg6+ql94yxiSXqfYENe1mwEP1RU=",
  +      "integrity": "sha512-bpC7GYwiDYQ4wYLe+FA8lhRjhQCMcQGuSgGGqDkg/QerRWw9CmGRT0iSOVRSZJ29NMLZgIzqaljJ63oaL4NIJQ==",
         "dev": true,
         "engines": {
           "node": ">=4"
  ```
