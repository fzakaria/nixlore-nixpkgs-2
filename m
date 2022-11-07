From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 07 Nov 2022 11:39:42 +0000
Message-ID: <189977.rc1015320298@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011952535@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011952535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1015320298
X-GitHub-Login: toonn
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

I agree docs are a necessity. I'm not sure how we could make things any more discoverable though, hooks are particularly bad from that perspective in general.
