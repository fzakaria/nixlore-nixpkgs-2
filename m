From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:26:01 +0000
Message-ID: <189977.rc1014728781@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1012991018@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1012991018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014728781
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +# Useful for performing the installPhase of swiftpm packages.
> +swiftpmBinPath() {
> +    local flagsArray=(
> +        -c "${swiftpmBuildConfig-release}"
> +        $swiftpmFlags "${swiftpmFlagsArray[@]}"
> +    )
> +
> +    swift-build --show-bin-path "${flagsArray[@]}"

I think this flag is specifically meant to be scriptable. `TERM=dumb` was to fix broken progress indicators in builds. It doesn't appear to be necessary here.
