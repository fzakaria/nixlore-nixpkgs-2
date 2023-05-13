From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Sat, 13 May 2023 10:06:53 +0000
Message-ID: <220057.rc1192959567@nixpkgs.nixlore.dev>
In-Reply-To: <220057.rc1185448701@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.rc1185448701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1192959567
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.0.28";
> +
> +  src = fetchFromGitHub {
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "fd3ecada218f41929c6d430acba3561e5ebfaf08";
> +    sha256 = "sha256-pIZThgb0wRmhNi3YrYTC+Tr6a/4Q7CWuHw+icjb1p8g=";
> +  } + "/go/cli/mcap";

```diff
diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
index b6ae32e563f..5cf9459130e 100644
--- a/pkgs/development/tools/mcap/mcap-cli/default.nix
+++ b/pkgs/development/tools/mcap/mcap-cli/default.nix
@@ -12,10 +12,14 @@ buildGoModule rec {
     repo = "mcap";
     rev = "fd3ecada218f41929c6d430acba3561e5ebfaf08";
     sha256 = "sha256-pIZThgb0wRmhNi3YrYTC+Tr6a/4Q7CWuHw+icjb1p8g=";
-  } + "/go/cli/mcap";
+  };
+
+  sourceRoot = "source/go/cli/mcap";
 
   vendorHash = "sha256-3TSwOgTIaBg5U8UdQ74LmsS8gS05Yw02JjfaIN9fKQQ=";
 
+  GOWORK = "off";
+
   # tests are currently failing because the test mcap files are in another directory in the repo
   doCheck = false;
 

```
