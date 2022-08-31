From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aws-sdk-cpp:_unpin_i686_instead_remove_failing_?= =?utf-8?q?test_and_mark_broken_w=E2=80=A6?=
Date: Wed, 31 Aug 2022 15:22:31 +0000
Message-ID: <188983.rc959722541@nixpkgs.nixlore.dev>
In-Reply-To: <188983.rc958756448@nixpkgs.nixlore.dev>
References: <188983@nixpkgs.nixlore.dev> <188983.rc958756448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188983#discussion_r959722541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -127,5 +120,7 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ eelco orivej ];
> +    # building ec2 runs out of memory: cc1plus: out of memory allocating 33554372 bytes after a total of 74424320 bytes
> +    broken = ((builtins.elem "ec2" apis) || (builtins.elem "*" apis));

Yes, right. Totally missed this. Thanks!
