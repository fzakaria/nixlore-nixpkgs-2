From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: 1.2.0 -> 1.5.0
Date: Sun, 27 Nov 2022 16:02:58 +0000
Message-ID: <202613.rc1032955438@nixpkgs.nixlore.dev>
In-Reply-To: <202613.patch.4768e6308833@nixpkgs.nixlore.dev>
References: <202613@nixpkgs.nixlore.dev> <202613.patch.4768e6308833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202613#discussion_r1032955438
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -1,40 +1,31 @@
> [...]
>      cmake
>    ];
>  
> -  buildInputs = [
> -    zeromq
> -    cppzmq
> -  ];
> -

```suggestion
  passthru.tests = {
    unittest = runCommand "${finalAttrs.pname}-unittest" {} ''
      ${finalAttrs.finalPackage}/bin/ursadb_test > $out
      if [[ `cat $out` != *"All tests passed"*  ]]; then
        echo "Error: test failed"
        exit 1
      fi
    '';
    bench = runCommand "${finalAttrs.pname}-bench" {} ''
      ${finalAttrs.finalPackage}/bin/ursadb_bench > $out
    '';
  };

```
