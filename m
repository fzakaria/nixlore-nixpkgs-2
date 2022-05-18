From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:56:55 +0000
Message-ID: <162484.rc876006242@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875957666@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875957666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r876006242
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,35 @@
> [...]
> +  }];
> +  configFile = writeTextFile {
> +    name = "keter.yml";
> +    text = (lib.generators.toYAML { } str);
> +  };
> +
> +in stdenv.mkDerivation {
> +  name = lib.strings.sanitizeDerivationName "keter-bundle";

sorry, this must have leaked trough all my copy paste editing. I shall remove the sanitization
