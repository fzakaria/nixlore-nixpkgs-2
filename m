From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Wed, 28 Sep 2022 19:43:35 +0000
Message-ID: <191231.rc982797844@nixpkgs.nixlore.dev>
In-Reply-To: <191231.patch.f2196307d635@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.patch.f2196307d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r982797844
X-GitHub-Login: SuperSandro2000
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

```suggestion
  tlsCert = pkgs.runCommand "selfSignedCerts" {
    nativeBuildInputs = with pkgs; [ openssl ];
  } ''
    mkdir -p $out
    openssl req -x509 \
```
