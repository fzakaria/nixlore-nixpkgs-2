From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exploitdb: init at 2021-05-22
Date: Sun, 23 May 2021 22:52:53 +0000
Message-ID: <124209.rc637612252@nixpkgs.nixlore.dev>
In-Reply-To: <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
References: <124209@nixpkgs.nixlore.dev> <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124209#discussion_r637612252
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    cp --recursive ./* $out/bin
> +    cp ./.searchsploit_rc $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/offensive-security/exploitdb";
> +    description = "Archive of public exploits and corresponding vulnerable software, developed for use by penetration testers and vulnerability researchers.";
> +    license = lib.licenses.gpl2;

Headers contains other licenses like [GPL3+](https://github.com/offensive-security/exploitdb/blob/master/exploits/php/webapps/11263.php) or [MIT](https://github.com/offensive-security/exploitdb/blob/master/shellcodes/linux_x86-64/41503.nasm). I assume that there could me more.

```suggestion
    license = with licenses; [ gpl2Plus gpl3Plus mit ];
```
