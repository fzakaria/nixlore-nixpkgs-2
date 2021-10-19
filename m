From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Tue, 19 Oct 2021 12:30:34 +0000
Message-ID: <142123.rc731813342@nixpkgs.nixlore.dev>
In-Reply-To: <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731813342
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      url = "https://github.com/lourkeur/uwufetch/commit/de561649145b57d8750843555e4ffbc1cbcb01f0.patch";
> +      sha256 = "sha256-KR81zxGlmthcadYBdsiVwxa5+lZUtqP7w0O4uFuputE=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installFlags = "PREFIX=${placeholder "out"}/bin LIBDIR=${placeholder "out"}/lib MANDIR=${placeholder "out"}/share/man/man1";

```suggestion
  installFlags = [
    "PREFIX=${placeholder "out"}/bin"
    "LIBDIR=${placeholder "out"}/lib"
    "MANDIR=${placeholder "out"}/share/man/man1"
  ];
```
