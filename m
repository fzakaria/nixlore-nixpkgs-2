From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: drop PHP 8.0 support, add PHP 8.2 support
Date: Wed, 18 Sep 2024 11:26:06 +0000
Message-ID: <227026.c2358211155@nixpkgs.nixlore.dev>
In-Reply-To: <227026@nixpkgs.nixlore.dev>
References: <227026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227026#issuecomment-2358211155
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I can submit a PR later today.

I need some custom PHP config anyways. My current workaround is using:
```nix
services.unit.package =
  let
    php82-unit =
      (pkgs.php82.withExtensions (
        { all, enabled }:
        enabled
        ++ (with all; [
          imagick
          redis
        ])
      )).override
        {
          embedSupport = true;
          apxs2Support = false;
          systemdSupport = false;
          phpdbgSupport = false;
          cgiSupport = false;
          fpmSupport = false;
        };
  in
  pkgs.unit.overrideAttrs (
    finalAttrs: previousAttrs: {
      postConfigure = ''
        ${previousAttrs.postConfigure}
        ./configure php    --module=php82    --config=${php82-unit.unwrapped.dev}/bin/php-config --lib-path=${php82-unit}/lib
      '';
    }
  );
```
