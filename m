From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:29:44 +0000
Message-ID: <189977.rc1014729101@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011952535@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011952535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014729101
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +
> +if [ -z "${dontUseSwiftpmCheck-}" -a -z "${checkPhase-}" ]; then
> +    checkPhase=swiftpmCheckPhase
> +fi
> +
> +# Helper used to find the binary output path.
> +# Useful for performing the installPhase of swiftpm packages.
> +swiftpmBinPath() {

I don't really like that this function is difficult to find, though. Pretty much every package using swiftpm will end up using this in their installPhase. I think we should add a Swift section to our documentation (when this lands on master), but I wonder if that's enough.
