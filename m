From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EasyOCR: init at 1.6.2
Date: Sat, 05 Nov 2022 18:22:55 +0000
Message-ID: <196693.rc1014674883@nixpkgs.nixlore.dev>
In-Reply-To: <196693.patch.314ba1217536@nixpkgs.nixlore.dev>
References: <196693@nixpkgs.nixlore.dev> <196693.patch.314ba1217536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196693#discussion_r1014674883
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3873,6 +3873,8 @@ with pkgs;
>  
>    easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
>  
> +  EasyOCR = with python3.pkgs; toPythonApplication EasyOCR;

Nit: can we make this top-level attribute name lower-case please?

Rationale: it seems pretty common to have package names in lisp-case, and it makes `nix run nixpkgs#easyocr` work without having to set meta.mainProgram.
