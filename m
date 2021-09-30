From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Thu, 30 Sep 2021 15:21:50 +0000
Message-ID: <139573.rc719516609@nixpkgs.nixlore.dev>
In-Reply-To: <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719516609
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ''
> +    else ''
> +      ${bqn-path} genRuntime ${mlochbaum-bqn}
> +    '';
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "single-c"

Is there a reason not to be using one of `single-o3` or `single-o3g` to have an optimised build here?
