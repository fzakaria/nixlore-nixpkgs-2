From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Thu, 10 Mar 2022 03:54:17 +0000
Message-ID: <161801.rc823325083@nixpkgs.nixlore.dev>
In-Reply-To: <161801.rc822883301@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev> <161801.rc822883301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r823325083
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -17,7 +17,7 @@ let
>    # Contains the ruby version heuristics
>    rubyVersion = import ./ruby-version.nix { inherit lib; };
>  
> -  generic = { version, sha256 }: let
> +  generic = { version, revision, sha256 }: let

I don't think that makes sense without more changes. The `generic` function is private to this file, so it will only be called from the section that defines `ruby_2_7`, `ruby_3_0`, and `ruby_3_1`. These callers of the `generic` function should always specify the `revision` of the tag they're fetching.

Ideally the `revision` would be attached to the `src` attribute, so when the `src` was overridden it would use the new value or fall back to `"HEAD"`, but I don't see an easy way to implement this.
