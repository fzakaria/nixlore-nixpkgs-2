From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtsam: init at 4.3.0
Date: Thu, 12 Nov 2026 17:25:53 +0000
Message-ID: <550188.rc4553920904@nixpkgs.nixlore.dev>
In-Reply-To: <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
References: <550188@nixpkgs.nixlore.dev> <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550188#discussion_r4553920904
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112172553.fpQJHf5U2of_8wvl-ORBq-j6HfEcHYxQeIY5-KWLf6Q@z>

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    # TODO: remove after 4.3+; 4.2.2 declares cmake_minimum_required(VERSION 3.0)
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
> +
> +    (lib.cmakeBool "GTSAM_USE_SYSTEM_EIGEN" true)
> +    (lib.cmakeBool "GTSAM_USE_SYSTEM_METIS" false) # TODO: flip this after https://github.com/borglab/gtsam/pull/2631 lands
> +    (lib.cmakeBool "GTSAM_WITH_TBB" withTbb)
> +    (lib.cmakeBool "GTSAM_BUILD_TESTS" runTests)

```suggestion
    (lib.cmakeBool "GTSAM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
```

I found this pattern in Nixpkgs.
