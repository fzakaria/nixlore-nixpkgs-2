From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 03 Nov 2022 14:35:11 +0000
Message-ID: <189977.rc1012989448@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.0e08b082b894@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.0e08b082b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1012989448
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +
> +    echoCmd 'check flags' "${flagsArray[@]}"
> +    TERM=dumb swift-test "${flagsArray[@]}"
> +
> +    runHook postCheck
> +}
> +
> +if [ -z "${dontUseSwiftpmCheck-}" -a -z "${checkPhase-}" ]; then

```suggestion
if [ -z "${dontUseSwiftpmCheck-}" ] && [ -z "${checkPhase-}" ]; then
```
