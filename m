From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.tensorflow: mark insecure
Date: Mon, 03 Apr 2023 11:02:32 +0000
Message-ID: <224436.rc1155810930@nixpkgs.nixlore.dev>
In-Reply-To: <224436.patch.c9deaf22c435@nixpkgs.nixlore.dev>
References: <224436@nixpkgs.nixlore.dev> <224436.patch.c9deaf22c435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224436#discussion_r1155810930
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -201,5 +201,26 @@ in buildPythonPackage {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ jyp abbradar cdepillabout ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    knownVulnerabilities = [

FWIW, I think this better be `optionals (versionOlder version "2.12.0") [ ... ]` in case of the `-bin` package (there's a bunch of wheels listed in `binary-hashes.nix`)
