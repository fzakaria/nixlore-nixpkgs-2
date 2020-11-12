From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: check disallowed references with jitSupport disabled
Date: Thu, 12 Nov 2020 14:14:38 +0000
Message-ID: <103584.rc522136181@nixpkgs.nixlore.dev>
In-Reply-To: <103584.rc522115270@nixpkgs.nixlore.dev>
References: <103584@nixpkgs.nixlore.dev> <103584.rc522115270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103584#discussion_r522136181
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -210,6 +210,8 @@ let
>            sed -i "s|'--with-baseruby=${baseruby}/bin/ruby'||" $rbConfig
>          '';
>  
> +        disallowedReferences = op (!jitSupport) stdenv.cc;

Then I propose

```
        disallowedRequisites = op (!jitSupport) stdenv.cc.cc;
```

Since that checks the transitive closure and `stdenv.cc` will have `stdenv.cc.cc` in its closure.
