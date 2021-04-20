From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 3.1.3 -> 3.2.16
Date: Tue, 20 Apr 2021 16:32:26 +0000
Message-ID: <119932.rc616852447@nixpkgs.nixlore.dev>
In-Reply-To: <119932.patch.f16053c34d65@nixpkgs.nixlore.dev>
References: <119932@nixpkgs.nixlore.dev> <119932.patch.f16053c34d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119932#discussion_r616852447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -112,7 +112,17 @@ let
> [...]
> +          # Ruby prior to 3.0 has a bug the installer (tools/rbinstall.rb) but
> +          # the resulting error was swallowed. Newer rubygems no longer swallows
> +          # this error. We upgrade rubygems when rubygemsSupport is enabled, so
> +          # we have to fix this bug to prevent the install step from failing.
> +          # See https://github.com/ruby/ruby/pull/2930
> +          ++ op (!atLeast30 && rubygemsSupport)
> +            (fetchpatch {
> +              url = "https://github.com/ruby/ruby/pull/2930/commits/261d8dd20afd26feb05f00a560abd99227269c1c.patch";

```suggestion
              url = "https://github.com/ruby/ruby/commit/261d8dd20afd26feb05f00a560abd99227269c1c.patch";
```
