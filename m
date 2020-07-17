From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Fri, 17 Jul 2020 04:25:51 +0000
Message-ID: <93296.rc456210923@nixpkgs.nixlore.dev>
In-Reply-To: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r456210923
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "16nr7zq4l2si9pfckfinbqnv94hw51z2qcbygc9x81jbjlvg3003";
> +  };
> +
> +  buildInputs = [ pcre2 boost zlib lzham ];
> +
> +  meta = with stdenv.lib; {

`with <attrset>` is apparently [another anti-pattern](https://nix.dev/anti-patterns/language.html#with-attrset-expression).
