From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 14:00:52 +0000
Message-ID: <118725.rc608682735@nixpkgs.nixlore.dev>
In-Reply-To: <118725.patch.7b36a1ad090d@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev> <118725.patch.7b36a1ad090d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#discussion_r608682735
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fido2/default.nix b/pkgs/development/python-modules/fido2/default.nix
> @@ -9,17 +9,27 @@
> [...]
>      inherit pname version;
> -    sha256 = "1hzprnd407g2xh9kyv8j8pq949hwr1snmg3fp65pqfbghzv6i424";
> +    hash = "sha256-hoDuJSOOIwdZbrOQCg+MDZzJEYkUbtgDlUTxo6ad/m4=";
>    };
>  
>    propagatedBuildInputs = [ six cryptography ];
>  
>    checkInputs = [ mock pyfakefs ];

Maybe try using ``checkInputs = [ pytestCheckHook ... ];``? You might not need the custom checkPhase if that works. Pytest should nominally run all ``unittest`` tests out-of-the-box.
