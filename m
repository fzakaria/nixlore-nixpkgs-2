From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xandikos: 0.2.8 -> 0.2.10
Date: Fri, 08 Sep 2023 04:00:19 +0000
Message-ID: <253612.rc1319327799@nixpkgs.nixlore.dev>
In-Reply-To: <253612.patch.42deb69b51cb@nixpkgs.nixlore.dev>
References: <253612@nixpkgs.nixlore.dev> <253612.patch.42deb69b51cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253612#discussion_r1319327799
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
> @@ -1,38 +1,71 @@
> [...]
> -  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>    disabledTests = [
>      # these tests are failing due to the following error:
> -    # TypeError: expected str, bytes or os.PathLike object, not int
> -    "test_iter_with_etag"
> -    "test_iter_with_etag_missing_uid"
> +    # TypeError: index_entry_from_stat() missing 1 required positional argument

I think something is wrong.
Do these tests also fail upstream?
