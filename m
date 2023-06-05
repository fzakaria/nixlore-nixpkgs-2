From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduinoOTA: init at 1.4.1
Date: Mon, 05 Jun 2023 10:28:15 +0000
Message-ID: <232055.rc1217868004@nixpkgs.nixlore.dev>
In-Reply-To: <232055.patch.672fe6521a45@nixpkgs.nixlore.dev>
References: <232055@nixpkgs.nixlore.dev> <232055.patch.672fe6521a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232055#discussion_r1217868004
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduinoOTA/default.nix b/pkgs/development/embedded/arduino/arduinoOTA/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sed -i 's/\(versionString        = "\)/\1${version}/' version/version.go
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/arduino/arduinoOTA";
> +    description = "arduinoOTA is a tool for uploading programs to Arduino boards over a network.";

```suggestion
    description = "A tool for uploading programs to Arduino boards over a network";
```
missed this the first time, in nixpkgs descriptions the name of the program shouldn't be repeated and sentences are supposed to end without punctuation.
