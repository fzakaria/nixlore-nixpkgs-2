From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/microsoft-edge: Reuse chromium tests to add tests for microsoft-edge
Date: Mon, 30 Oct 2023 15:46:27 +0000
Message-ID: <257165.rc1376440711@nixpkgs.nixlore.dev>
In-Reply-To: <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
References: <257165@nixpkgs.nixlore.dev> <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257165#discussion_r1376440711
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -254,9 +256,9 @@ mapAttrs (channel: chromiumPkg: makeTest {
>          # TODO: Fix copying all of the text to the clipboard
>  
>  
> -    with test_new_win("version_info", "chrome://version", "About Version") as clipboard:
> +    with test_new_win("version_info", "chrome://version", "About (:?v|V)ersion") as clipboard:

```suggestion
    with test_new_win("version_info", "chrome://version", "About [vV]ersion") as clipboard:
```
