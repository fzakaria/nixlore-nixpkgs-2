From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Sun, 08 May 2022 14:47:13 +0000
Message-ID: <171640.rc867502147@nixpkgs.nixlore.dev>
In-Reply-To: <171640.patch.caa832cbc6a4@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.patch.caa832cbc6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r867502147
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -18,6 +18,7 @@ mkDerivation rec {
>      tar xf data.tar.*
>    '';
>  
> +  outputs = [ "out" "dev" ];

By convention, `outputs` attribute goes between `pname`/`version` and `src`. See https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
