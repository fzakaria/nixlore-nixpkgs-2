From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Expose generic builder
Date: Sun, 26 Jun 2022 11:34:08 +0000
Message-ID: <173390.rc906800049@nixpkgs.nixlore.dev>
In-Reply-To: <173390.patch.b622c6ee0123@nixpkgs.nixlore.dev>
References: <173390@nixpkgs.nixlore.dev> <173390.patch.b622c6ee0123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173390#discussion_r906800049
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -256,6 +256,10 @@ let
>      ) args; in self;
>  
>  in {
> +  inherit rubyVersion;
> +
> +  rubyGenericBuilder = generic;

```suggestion
  mkRubyVersion = rubyVersion;

  mkRubyGenericBuilder = generic;
```
A lot of constructors in nixpkgs start with `mk`, so let's follow that convention.
