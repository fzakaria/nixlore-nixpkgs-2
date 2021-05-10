From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjwt: revert approach to conditionally disable test in override; home-assistant: fix build
Date: Mon, 10 May 2021 16:29:49 +0000
Message-ID: <122461.rc629503449@nixpkgs.nixlore.dev>
In-Reply-To: <122461.patch.b70ae7c2788b@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev> <122461.patch.b70ae7c2788b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461#discussion_r629503449
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -38,8 +38,17 @@ let
> [...]
> +    (self: super: {
> +      pyjwt = super.pyjwt.overridePythonAttrs (oldAttrs: rec {
> +        version = "1.7.1";
> +        src = oldAttrs.src.override {
> +          sha256 = "15hflax5qkw1v6nssk1r0wkj83jgghskcmn875m3wgvpzdvajncd";
> +        };
> +        disabledTests = [
> +          "test_ec_verify_should_return_false_if_signature_invalid"

I guess that I was looking for this but ended up somewhere else.
