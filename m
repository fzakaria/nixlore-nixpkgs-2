From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix tests on darwin
Date: Mon, 08 Aug 2022 23:43:21 +0000
Message-ID: <185634.rc940752987@nixpkgs.nixlore.dev>
In-Reply-To: <185634.patch.078ecdaf985e@nixpkgs.nixlore.dev>
References: <185634@nixpkgs.nixlore.dev> <185634.patch.078ecdaf985e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185634#discussion_r940752987
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -125,13 +125,30 @@ buildPythonApplication rec {
> [...]
> +      --replace test_fish_integration dont_test_fish_integration
> +    substituteInPlace kitty_tests/open_actions.py \
> +      --replace test_parsing_of_open_actions dont_test_parsing_of_open_actions
> +    substituteInPlace kitty_tests/ssh.py \
> +      --replace test_ssh_connection_data dont_test_ssh_connection_data
> +    substituteInPlace kitty_tests/fonts.py \
> +      --replace 'class Rendering(BaseTest)' 'class Rendering'
> +  '' else "";

Too late now, but we tend to do this pattern with `optionalString`

```
  preCheck = lib.optionalString stdenv.isDarwin ''
    blah blah blah
  '';
```
