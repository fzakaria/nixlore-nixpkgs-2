From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 11:22:55 +0000
Message-ID: <156274.rc790648869@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r790648869
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
> @@ -0,0 +1,98 @@
> [...]
> +      ln -s $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +in
> +# Package with cups in FHS sandbox, because JAVA bin expects "/usr/bin/lpr" for printing.

That's annoying. I wonder if we can patch the binary somehow?
