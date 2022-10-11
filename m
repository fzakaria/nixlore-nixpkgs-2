From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Tue, 11 Oct 2022 16:58:19 +0000
Message-ID: <112083.rc992574435@nixpkgs.nixlore.dev>
In-Reply-To: <112083.patch.11ff33e7dd9d@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev> <112083.patch.11ff33e7dd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#discussion_r992574435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +72,108 @@
> [...]
> +      normalizedPathString = pathLike: toString (/. + pathLike);
> +      pre = normalizedPathString prefixPath;
> +      other = normalizedPathString otherPath;
> +    in
> +      if pre == "/" # root is the only path that already ends in "/"
> +      then true
> +      else
> +        hasPrefix (pre + "/") (other + "/");

It's a bit obscure why `+ "/"` is needed. From what I can tell, it's so that `/some/path` doesn't match as a prefix of `/some/pathpath`. While `hasPrefix (pre + "/") other` would fix that, this would then break for when `pre == other`. So adding the `"/"` to `other` as well makes it work when the same path is a prefix of itself.
