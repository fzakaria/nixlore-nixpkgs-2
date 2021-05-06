From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 08:41:29 +0000
Message-ID: <121896.rc627202427@nixpkgs.nixlore.dev>
In-Reply-To: <121896@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627202427
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/test-utilities.nix b/pkgs/build-support/test-utilities.nix
> @@ -0,0 +1,8 @@
> +{ runCommand }:
> +
> +{
> +    testVersion = command: args: version: runCommand "test-version" { meta.timeout = 3; } ''

```suggestion
    testVersion = command: args: version: runCommand "test-version" { meta.timeout = 60; } ''
```

The need for a timeout should be exceedingly rare, whereas load can be unpredictable. Let's avoid false negatives, because those come at the much greater cost: getting a human involved.
