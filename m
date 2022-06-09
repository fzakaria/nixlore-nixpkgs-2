From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfrankenstein: init at 0.9.1
Date: Thu, 09 Jun 2022 14:12:08 +0000
Message-ID: <177031.rc893557416@nixpkgs.nixlore.dev>
In-Reply-To: <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev> <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031#discussion_r893557416
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pdfrankenstein/default.nix b/pkgs/applications/office/pdfrankenstein/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ gtk3 glib ];
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +
> +  postInstall = ''
> +    install -Dm0644 LICENSE "$out/share/licenses/${pname}/LICENSE"
> +    install -Dm0644 ${pname}.desktop -t "$out/share/applications/"
> +    install -Dm0644 icon.svg "$out/share/icons/hicolor/scalable/apps/${pname}.svg"

Please don't substitute pname here. It adds no benefit and makes the code less accessible
