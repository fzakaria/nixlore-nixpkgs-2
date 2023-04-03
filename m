From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 07:03:36 +0000
Message-ID: <224383.rc1155555517@nixpkgs.nixlore.dev>
In-Reply-To: <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.patch.205fa27e47f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1155555517
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 cdecrypt $out/bin/cdecrypt
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility that decrypts Wii U NUS content files.";
> +    homepage = "https://github.com/VitaSmith/cdecrypt";

Allows tools (e.g., `nix-update`) to link to the changelog in the commit messages and/or add it to the PR description of the update.

```suggestion
    homepage = "https://github.com/VitaSmith/cdecrypt";
    changelog = "https://github.com/VitaSmith/cdecrypt/releases/tag/v${version}";
```
