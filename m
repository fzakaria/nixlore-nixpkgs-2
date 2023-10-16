From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scantailor-universal: init at 0.2.14
Date: Mon, 16 Oct 2023 09:19:20 +0000
Message-ID: <260983.rc1360371012@nixpkgs.nixlore.dev>
In-Reply-To: <260983.patch.ec65f9cfd908@nixpkgs.nixlore.dev>
References: <260983@nixpkgs.nixlore.dev> <260983.patch.ec65f9cfd908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260983#discussion_r1360371012
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/scantailor/universal.nix b/pkgs/applications/graphics/scantailor/universal.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ cmake wrapQtAppsHook qttools ];
> +
> +  meta = with lib; {
> +    description = "Interactive post-processing tool for scanned pages";
> +    homepage = "https://github.com/trufanov-nok/scantailor";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ unclamped ];
> +    platforms = platforms.unix;

Almost there. Only one nitpick left.

```suggestion
    platforms = platforms.unix;
    mainProgram = "scantailor-universal-cli";
```
