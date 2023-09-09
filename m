From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlender: 0.9.2 -> 0.10.3
Date: Sat, 09 Sep 2023 14:14:21 +0000
Message-ID: <242295.rc1320575085@nixpkgs.nixlore.dev>
In-Reply-To: <242295.patch.d3650c779ff8@nixpkgs.nixlore.dev>
References: <242295@nixpkgs.nixlore.dev> <242295.patch.d3650c779ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242295#discussion_r1320575085
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/karlender/default.nix b/pkgs/applications/office/karlender/default.nix
> @@ -6,38 +6,67 @@
> [...]
> -    substituteInPlace build.rs --replace "// gra::build" "gra::build"
>    '';
>  
> +  preBuild = ''
> +    cargo gra gen
> +  '';
> +
> +  # test domain::time::tests::test_get_correct_offset_for_dst ... FAILED

I think it's possible to disable only a single test. Could you verify that? and perhaps look up for upstream reports about this failure, and ideally link to such a report in a comment.
