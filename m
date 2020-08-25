From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viw: init at 20171029
Date: Tue, 25 Aug 2020 14:58:05 +0000
Message-ID: <96285.rc476516127@nixpkgs.nixlore.dev>
In-Reply-To: <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
References: <96285@nixpkgs.nixlore.dev> <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96285#discussion_r476516127
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/viw/default.nix b/pkgs/applications/editors/viw/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = "2cf317f6d82a6fa58f284074400297b6dc0f44c2";
> +    sha256 = "0bnkh57v01zay6ggk0rbddaf75i48h8z06xsv33wfbjldclaljp1";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  buildPhase = "CC=cc make build";

```suggestion
  makeFlags = [
    "CC=cc"
  ];
```

should do the trick.
