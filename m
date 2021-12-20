From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Mon, 20 Dec 2021 08:46:15 +0000
Message-ID: <151287.rc772175645@nixpkgs.nixlore.dev>
In-Reply-To: <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev> <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#discussion_r772175645
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    for pfile in $out/share/${pname}${year}/jre/lib/{,ext/}*.jar.pack; do

As far I can see: this can go into the install phase.
