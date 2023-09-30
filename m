From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbook: init at 0.7.3
Date: Sat, 30 Sep 2023 01:44:35 +0000
Message-ID: <258128.rc1341878164@nixpkgs.nixlore.dev>
In-Reply-To: <258128.patch.0d78d63be454@nixpkgs.nixlore.dev>
References: <258128@nixpkgs.nixlore.dev> <258128.patch.0d78d63be454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258128#discussion_r1341878164
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unbook/package.nix b/pkgs/by-name/un/unbook/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/unbook --prefix PATH : ${lib.makeBinPath [ calibre ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Ebook → self-contained HTML; an {epub, mobi, azw, azw3, lit, chm} converter that outputs a single HTML file with images inlined as data: URIs";

```suggestion
    description = "An ebook to self-contained-HTML converter";
```

You can pick the first paragraph of website and use it as `longDescription` if you deem it necessary.
