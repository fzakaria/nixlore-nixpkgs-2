From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 07 Feb 2023 18:07:11 +0000
Message-ID: <209099.rc1099025512@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1099003160@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1099003160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1099025512
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -190,6 +195,70 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      => <error>
> +  */
> +  subpath.join =
> +    # The list of subpaths to join together
> +    subpaths:
> +    assert assertAll isValid subpaths (i: path: ''
> +      lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string:
> +          ${subpathInvalidReason path}'');

Never mind, I split that function into https://github.com/NixOS/nixpkgs/pull/215166
