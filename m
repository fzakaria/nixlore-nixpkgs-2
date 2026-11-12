From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtsam: init at 4.3.0
Date: Thu, 12 Nov 2026 17:25:41 +0000
Message-ID: <550188.rc4553918613@nixpkgs.nixlore.dev>
In-Reply-To: <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
References: <550188@nixpkgs.nixlore.dev> <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550188#discussion_r4553918613
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112172541.ydBBgq2lqAHJXgPql9FPtcgoXUDm8spdmzyzERGeQ5g@z>

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  boost,
> +  cmake,
> +  eigen,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  onetbb,
> +  testers,
> +  runTests ? false,

```suggestion
```

Having tests be configurable in package parameters isn't very common in Nixpkgs (more often with the name `enableTests`) as it's simple to do it with `overrideAttrs`. I'd probably also recommend that tests are on by default so Nixpkgs builder infrastructure runs them and most end users won't have to run the build themselves.

Compare:
```
pkgs.gtsam.override { runTests = false; }
# vs
pkgs.gtsam.overrideAttrs { doCheck = false; }
```
