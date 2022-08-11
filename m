From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: add Java dependency
Date: Thu, 11 Aug 2022 06:58:03 +0000
Message-ID: <185816.rc943153149@nixpkgs.nixlore.dev>
In-Reply-To: <185816.patch.7b7966a3b2bd@nixpkgs.nixlore.dev>
References: <185816@nixpkgs.nixlore.dev> <185816.patch.7b7966a3b2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185816#discussion_r943153149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix b/pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix
> @@ -16,6 +20,13 @@ bundlerApp {
> [...]
>    ];
>  
> +  buildInputs = [ makeWrapper ];
> +
> +  postBuild = lib.concatMapStrings (exe: ''
> +    wrapProgram $out/bin/${exe} \
> +      --prefix PATH : ${path}
> +  '') exes;

```suggestion
  '') exes);
```
