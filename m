From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 03 Nov 2022 14:34:18 +0000
Message-ID: <189977.rc1012988331@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.0e08b082b894@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.0e08b082b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1012988331
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +
> +    echoCmd 'build flags' "${flagsArray[@]}"
> +    TERM=dumb swift-build "${flagsArray[@]}"
> +
> +    runHook postBuild
> +}
> +
> +if [ -z "${dontUseSwiftpmBuild-}" -a -z "${buildPhase-}" ]; then

`-a` is actually an XSI extension and is broadly considered deprecated. This [StackExchange](https://unix.stackexchange.com/questions/57840/posix-test-and-a) question has some more detail.
```suggestion
if [ -z "${dontUseSwiftpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
```
