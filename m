From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sun, 17 Sep 2023 14:39:54 +0000
Message-ID: <255080.rc1328102223@nixpkgs.nixlore.dev>
In-Reply-To: <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1328102223
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/internal_db_update_nix.patch b/pkgs/development/python-modules/manuf/internal_db_update_nix.patch
> @@ -0,0 +1,51 @@
> [...]
> ++++ b/manuf/test/test_manuf.py
> +@@ -8,7 +8,8 @@ class ManufTestCase(unittest.TestCase):
> + 
> +     def setUp(self):
> +         self.manuf = manuf.MacParser(manuf_name="manuf/test/manuf")
> +-    #
> ++
> ++    @unittest.skip("Won't work on nix, requires internet access")

We can use `disabledTests` with `pytestCheckHook`.
