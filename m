From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 17:35:22 +0000
Message-ID: <191231.rc983846831@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982797844@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982797844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983846831
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/birdsitelive.nix b/nixos/tests/birdsitelive.nix
> @@ -0,0 +1,118 @@
> [...]
> +  dbPassword = "ZlNMy3XYSASsgU0iIZvtvqWw";
> +  descramble = with lib; builtins.replaceStrings
> +    (stringToCharacters "QTpVmZ1zLgrjiDa6OtIeGEK4hkdn5BoPYysCb8Rq0XSWJxMNclwfAHFU923vu7")
> +    (stringToCharacters "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz");
> +
> +  tlsCert = pkgs.runCommand "selfSignedCerts" { } ''
> +    mkdir -p $out
> +    ${pkgs.openssl}/bin/openssl req -x509 \

Corrected as requested.
