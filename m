From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Mon, 03 Jul 2023 00:53:46 +0000
Message-ID: <223144.rc1249961452@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#discussion_r1249961452
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -350,6 +350,62 @@ rec {
> [...]
> +        cp "argbashed-script.sh" "$out/argbashed-script.sh"
> +      '';
> +    in
> +    writeShellApplication {
> +      inherit name;
> +      inherit runtimeInputs;
> +      inherit checkPhase;
> +      text = builtins.readFile "${argbashedText}/argbashed-script.sh";

```suggestion
      text = builtins.readFile "${argbashedText}";
```
