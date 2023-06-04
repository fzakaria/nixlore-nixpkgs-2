From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-corelibs: set NIX_COREFOUNDATION_RPATH in a hook
Date: Sun, 04 Jun 2023 12:29:05 +0000
Message-ID: <234861.rc1216644496@nixpkgs.nixlore.dev>
In-Reply-To: <234861.patch.0d3355a439f2@nixpkgs.nixlore.dev>
References: <234861@nixpkgs.nixlore.dev> <234861.patch.0d3355a439f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234861#discussion_r1216644496
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/pure-corefoundation-hook.sh b/pkgs/os-specific/darwin/swift-corelibs/pure-corefoundation-hook.sh
> @@ -0,0 +1,7 @@
> +usePureCoreFoundation() {
> +# Avoid overriding value set by the impure CF
> +    if [ -z "${NIX_COREFOUNDATION_RPATH:-}" ]; then
> +        export NIX_COREFOUNDATION_RPATH=@out@/Library/Frameworks

I'm not very familiar with setup hooks. `@out@` is substituted right before running them?
