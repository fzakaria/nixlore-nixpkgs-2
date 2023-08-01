From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testdisk-qt: fix desktop file paths
Date: Tue, 01 Aug 2023 07:42:10 +0000
Message-ID: <244842.rc1280228881@nixpkgs.nixlore.dev>
In-Reply-To: <244842.rc1278376418@nixpkgs.nixlore.dev>
References: <244842@nixpkgs.nixlore.dev> <244842.rc1278376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244842#discussion_r1280228881
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -26,6 +26,11 @@ assert enableQt -> qwt != null;
>      sha256 = "1zlh44w67py416hkvw6nrfmjickc2d43v51vcli5p374d5sw84ql";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace linux/qphotorec.desktop \
> +      --replace "/usr" "$out"

Autostart specification: https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html.
