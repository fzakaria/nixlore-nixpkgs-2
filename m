From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:40:41 +0000
Message-ID: <110473.rc562636878@nixpkgs.nixlore.dev>
In-Reply-To: <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562636878
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "CKjndWXDLxQ5epco/+TwRFxftbeMhYp/7NOWglF6EL8=";
> +  };
> +  modRoot = "src";
> +
> +  patches = [
> +    ./toolbox_paths.patch
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/containers/toolbox/pull/675.patch";

We usually prefer using the commits directly rather than the PR diff, e.g.

https://github.com/NixOS/nixpkgs/blob/9a92886922d507de4b34d98995ba3e19442624a2/pkgs/development/ruby-modules/bundix/default.nix#L21-L24

It's fine for now but it should be changed prior to merging.
