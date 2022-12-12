From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 20:28:32 +0000
Message-ID: <205190.rc1046359020@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044944599@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044944599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046359020
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +          # multiply by two due to the interleaved layout of `parts`
> +          value = elemAt parts ((skipStart + index) * 2);
> +        in
> +
> +        # We don't support ".." components, see ./path-design.md
> +        if value == ".." then
> +          throw "${errorPrefix}: Path string contains contains a `..` component, which is not supported"
> +        # Otherwise just return the part unchanged

This sounds a bit premature, we don't even know if we need a relative normalisation yet. Personally I don't think we'll ever need it. The main argument against doing this is really the "it's slower", which I think is a strong one.

In fact, you just made me think of another optimization we could do: Check for `..` components using the regex. This saves us a whole bunch of `if` checks

Edit: Implemented in https://github.com/NixOS/nixpkgs/pull/205190/commits/c0df5dd697b7f113d9419b627b09e33f72604eb3
