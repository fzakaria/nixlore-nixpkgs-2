From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.1
Date: Sun, 18 Oct 2020 01:38:31 +0000
Message-ID: <100827.c711104050@nixpkgs.nixlore.dev>
In-Reply-To: <100827@nixpkgs.nixlore.dev>
References: <100827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100827#issuecomment-711104050
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [or-tools 8.0 release notes](https://github.com/google/or-tools/releases/tag/v8.0) call out that or-tools now requires abseil-cpp to be built in C++17 mode, and I’ve empirically confirmed that this is needed.

```diff
--- a/pkgs/development/libraries/abseil-cpp/default.nix
+++ b/pkgs/development/libraries/abseil-cpp/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [ cmake ];

+  cmakeFlags = [ "-DCMAKE_CXX_STANDARD=17" ];
+
   meta = with stdenv.lib; {
     description = "An open-source collection of C++ code designed to augment the C++ standard library";
     homepage = "https://abseil.io/";
```

We’ll need to check if this will work for other abseil-cpp dependents, or if we need to make this a parameter…
