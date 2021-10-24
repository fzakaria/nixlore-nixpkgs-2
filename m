From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sun, 24 Oct 2021 14:44:51 +0000
Message-ID: <142371.rc735129101@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r735129101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    wrapProgram $out/bin/quickget --prefix PATH : "${lib.makeBinPath runtimePaths}"
> +
> +    wrapProgram $out/bin/macrecovery --prefix PATH : "${lib.makeBinPath runtimePaths}"
> +
> +    wrapProgram $out/bin/quickemu --prefix PATH : "${lib.makeBinPath runtimePaths}"
> +
> +    runHook postInstall
> +

```suggestion
    runHook preInstall

    install -Dm755 -t "$out/bin" quickemu quickget macrecovery

   for f in quickget macrecovery quickemu; do
    wrapProgram $out/bin/$f --prefix PATH : "${lib.makeBinPath runtimePaths}"
   done

    runHook postInstall
```
