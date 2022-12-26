From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:14:33 +0000
Message-ID: <207770.rc1057301385@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057301385
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +      If so, please set enableOotRom to false and enableOotMqRom to true.
> +      If both are checked, Ship of Harkinian will be built with both ROMs.
> +      Alternatively, use the `shipwright-mq` package instead of `shipwright`.
> +    '';
> +    sha256 = {
> +      debug = "94bdeb4ab906db112078a902f4477e9712c4fe803c4efb98c7b97c3f950305ab";
> +      pal-gc = "f788793d27aac3f8d91be5f242c4134217c615bfddd5c70384521ea2153435d2";
> +    }.${romVariant};

Woudl be nice to give a more user-friendly error message if an unsupported variant was set:
```suggestion
    }.${romVariant} or (throw "Unsupported romVariant ${romVariant}. Valid options are 'debug' and 'pal-gc'.");
```
