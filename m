From: "Staff-d" <Staff-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Sun, 16 Apr 2023 18:13:03 +0000
Message-ID: <223593.rc1167991408@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#discussion_r1167991408
X-GitHub-Login: Staff-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # Python community edition
> +    nativeBuildInputs = [ autoPatchelfHook ];
> +    buildInputs = [ stdenv.cc.cc.lib ];
> +  };
> +  "8182" = {
> +    # Rust
> +    nativeBuildInputs = [ autoPatchelfHook ];
> +    commands = ''

Hi @GenericNerdyUsername,

first of all: thanks for this great PR! 

While trying to get the Github Copilot plugin to work with your changes I noticed that the contents of the `commands` attribute are never evaluated as these values are [folded into the mkDerivation](https://github.com/NixOS/nixpkgs/pull/223593/files#diff-6e224a37e2ae214200713075e7ad9790e8f693be60ccb854ba106a7a8b44037aR32) parameters in mkPlugin. It seems to be a leftover from your [old, closed PR](https://github.com/NixOS/nixpkgs/pull/191341) where you used this in attribute to construct a custom buildPhase. Am I missing something or should `buildPhase` be used here instead?
