From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Sat, 03 Jul 2021 12:02:08 +0000
Message-ID: <118185.c873397085@nixpkgs.nixlore.dev>
In-Reply-To: <118185@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#issuecomment-873397085
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, perl is required at build time.On Jul 3, 2021 04:56, Robert Hensing ***@***.***> wrote:
@roberth commented on this pull request.



In pkgs/tools/text/num-utils/default.nix:
> @@ -0,0 +1,26 @@
+{ lib, stdenv, fetchurl, perl }:
+
+stdenv.mkDerivation rec {
+  pname = "num-utils";
+  version = "0.5";
+
+  src = fetchurl {
+    url = "https://suso.suso.org/programs/num-utils/downloads/num-utils-${version}.tar.gz";
+    sha256 = "0kn6yskjww2agcqvas5l2xp55mp4njdxqkdicchlji3qzih2fn83";
+  };
+
+  buildInputs = [ perl ];

Can this line be removed?

—You are receiving this because you authored the thread.Reply to this email directly, view it on GitHub, or unsubscribe.
