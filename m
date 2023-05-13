From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zammad: 5.1.1 -> 5.4.1
Date: Sat, 13 May 2023 13:40:34 +0000
Message-ID: <231512.rc1192986049@nixpkgs.nixlore.dev>
In-Reply-To: <231512.patch.06c774fb8e6d@nixpkgs.nixlore.dev>
References: <231512@nixpkgs.nixlore.dev> <231512.patch.06c774fb8e6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231512#discussion_r1192986049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -129,6 +136,7 @@ stdenv.mkDerivation {
>    passthru = {
>      inherit rubyEnv yarnEnv;
>      updateScript = [ "${callPackage ./update.nix {}}/bin/update.sh" pname (toString ./.) ];
> +    passthru.tests.zammad = nixosTests.zammad;

```suggestion
    tests = { inherit (nixosTests) zammad; };
```

passthru.passthru....
