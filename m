From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: 1.2.0 -> 1.5.0
Date: Mon, 28 Nov 2022 17:17:09 +0000
Message-ID: <202613.rc1033824871@nixpkgs.nixlore.dev>
In-Reply-To: <202613.rc1032955438@nixpkgs.nixlore.dev>
References: <202613@nixpkgs.nixlore.dev> <202613.rc1032955438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202613#discussion_r1033824871
X-GitHub-Login: msm-code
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

Thanks for taking time to add this!

Looks like ursadb_test doesn't build with a new glibc version (due to something changing from a compile-constant to a variable). I've created an issue upstream to fix that: https://github.com/CERT-Polska/ursadb/issues/189. The fix will be applied in the next release (v1.6.0), so I think we can merge it as it is and add the tests later.
