From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Thu, 15 Jun 2023 01:53:34 +0000
Message-ID: <210423.rc1230331170@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1195770439@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1195770439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1230331170
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +174,104 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    removePrefix /foo /foo
> +    => "./."
> +    removePrefix /foo/bar /foo
> +    => <error>
> +    removePrefix /. /foo
> +    => "./foo"
> +  */
> +  removePrefix =

That API does make sense though.
