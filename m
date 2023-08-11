From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: init at 0.8.0
Date: Fri, 11 Aug 2023 08:01:41 +0000
Message-ID: <248470.rc1291025158@nixpkgs.nixlore.dev>
In-Reply-To: <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
References: <248470@nixpkgs.nixlore.dev> <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248470#discussion_r1291025158
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/immer/default.nix b/pkgs/development/libraries/immer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  dontBuild = true;
> +  dontUseCmakeBuildDir = true;
> +
> +  meta = with lib; {
> +    description = "Postmodern immutable and persistent data structures for C++ — value semantics at scale";
> +    homepage = "https://sinusoid.es/immer";

Tools (e.g., `nix-update`) can pick-up the changelog entry and add it to the commit message.

```suggestion
    homepage = "https://sinusoid.es/immer";
    changelog = "https://github.com/arximboldi/immer/releases/tag/v${version}";
```
