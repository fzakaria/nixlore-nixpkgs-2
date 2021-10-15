From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Fri, 15 Oct 2021 20:54:14 +0000
Message-ID: <141796.rc730111246@nixpkgs.nixlore.dev>
In-Reply-To: <141796.rc730088801@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.rc730088801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730111246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/test.patch b/pkgs/development/libraries/tracker/test.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/tests/libtracker-sparql/tracker-resource-test.c
> ++++ b/tests/libtracker-sparql/tracker-resource-test.c
> +@@ -58,7 +58,7 @@ test_resource_get_set_simple (void)
> + 	tracker_resource_set_uri (resource, "http://example.com/5", "http://example.com/");
> + 	tracker_resource_set_datetime (resource, "http://example.com/6", date_time);
> + 
> +-	g_assert_true (tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6);
> ++	g_assert_cmpfloat_with_epsilon (tracker_resource_get_first_double (resource, "http://example.com/1"), 0.6, FLT_EPSILON);

Carlos mentions DBL_EPSILON, which is likely better 2.22045e-16 compared to 1.19209e-07 in my tests.

Test repro
```nix
let
  nixpkgs = import ./. { };
  # nixpkgs = import <nixpkgs> { };
  test = nixpkgs.writeText "test.c" ''
    #include <float.h>
    #include <stdio.h>

    int main() {
        printf("%g\n", FLT_EPSILON);
        printf("%g\n", DBL_EPSILON);

        return 0;
    }
  '';
in
nixpkgs.
pkgsi686Linux.
runCommandCC "test" {} ''
  $CC -Wall -ggdb -std=c99 ${test} -o $out
  $out
''
```
