From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 11:28:01 +0000
Message-ID: <181866.rc3039203423@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039203423
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    makeWrapper $out/share/xu4 $out/bin/xu4 --chdir $out/share
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://xu4.sourceforge.net/";
> +    description = "Remake of the computer game Ultima IV";
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];

Hard-coding `platforms` to only `x86_64-linux` unnecessarily prevents evaluation/use on other Linux architectures if it would otherwise build (e.g., `aarch64-linux`). Suggestion (optional): use `platforms = platforms.linux;` (or a more specific `platforms` set if there is a real known limitation).
```suggestion
    platforms = platforms.linux;
```
