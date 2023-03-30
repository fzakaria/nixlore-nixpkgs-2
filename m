From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Thu, 30 Mar 2023 20:03:15 +0000
Message-ID: <223572.rc1153733935@nixpkgs.nixlore.dev>
In-Reply-To: <223572.patch.e75df8cd4eed@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev> <223572.patch.e75df8cd4eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#discussion_r1153733935
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/meshoptimizer/default.nix b/pkgs/development/libraries/meshoptimizer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "meshoptimizer";
> +    hash = "sha256-OWeptdnKFvTyfkz0sFCpiTI7323GfVE8vb8bNUBnslA=";
> +    rev = "49d9222385daf61a9ce75bb4699472408eb3df3e";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  outputs = [ "bin" "dev" "lib" "out" ];

I have noticed, that the "out" output is empty. I would probably go with this approach, that is documented here: https://github.com/NixOS/nixpkgs/blob/22.11/doc/stdenv/multiple-output.chapter.md#writing-a-split-derivation-sec-multiple-outputs-

So that means changing it to:  `outputs = [ "bin" "dev" "out" ];`
