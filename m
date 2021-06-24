From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 18:41:18 +0000
Message-ID: <126721.rc658195565@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658128928@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658128928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658195565
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    python39Packages.pyyaml   # Replaces: conf-python3-yaml
> +    dpkg                      # Replaces: conf-dpkg
> +  ];
> +  checkInputs = [
> +    odoc
> +    ounit
> +  ];
> +  doChecks = true;

Current errors:
```
runTest (__main__.DoseTests)
Test : exitcode_deb_buildcheck_64_notexistent
Group : buildcheck
Cmd : ./src/applications/debBuildcheck.exe notexistent
Expected file : /dev/null
Expected exitcode : 64
 ... Fatal error in module dose_applications.debBuildcheck: 
 You must at least specify the native architecture
```
---
```
runTest (__main__.DoseTests)
Test : exitcode_deb_buildcheck_64_missing
Group : buildcheck
Cmd : ./src/applications/debBuildcheck.exe --deb-native-arch=amd64 tests/DebianPackages/deb_buildcheck_profiles_packages
Expected file : /dev/null
Expected exitcode : 64
 ... Fatal error in module dose_applications.debBuildcheck: 
 You must provide a list of Debian Packages files and a Debian Sources file
```
---
```
runTest (__main__.DoseTests)
Test : exitcode_distcheck_64_notexistent
Group : distcheck
Cmd : ./src/applications/distcheck.exe --checkonly a -f -e cudf://notexistent
Expected file : /dev/null
Expected exitcode : 64
 ... Fatal error in module dose_common.input: 
 Input file notexistent does not exist.
```
---
```
runTest (__main__.DoseTests)
Test : exitcode_distcheck_64_parse_error
Group : distcheck
Cmd : ./src/applications/distcheck.exe --checkonly a -f -e cudf://tests/DebianPackages/Packages_20201226T144309Z_amd64.xz
Expected file : /dev/null
Expected exitcode : 64
 ... Fatal error in module doseparse.stdLoaders: 
 Error while parsing CUDF from tests/DebianPackages/Packages_20201226T144309Z_amd64.xz (line: 1): unexpected RFC 822 token
```
