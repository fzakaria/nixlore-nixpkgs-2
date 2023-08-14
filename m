From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Mon, 14 Aug 2023 09:34:25 +0000
Message-ID: <248318.rc1293231485@nixpkgs.nixlore.dev>
In-Reply-To: <248318.patch.d6713498c929@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev> <248318.patch.d6713498c929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#discussion_r1293231485
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
> @@ -132,7 +141,7 @@ rec {
>  
>              ### Verify that file contents are as expected
>              file_content = machine.succeed("cat ${user.home}/fcitx_test.out")
> -            assert file_content == "☺一下한कか\n"
> +            assert file_content == "☺一下한कかග\n"

`machine.send_chars("g\n")` doesn't output `ග`, but `ග\n` instead. Therefore, assertion on `file_content` failed.
You should use another key to enter the selection word such as ctrl, alt, or etc.
