From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpfmon: init at 2.50
Date: Mon, 04 Oct 2021 14:37:29 +0000
Message-ID: <140488.rc721429839@nixpkgs.nixlore.dev>
In-Reply-To: <140488.patch.04f959640594@nixpkgs.nixlore.dev>
References: <140488@nixpkgs.nixlore.dev> <140488.patch.04f959640594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140488#discussion_r721429839
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpfmon/default.nix b/pkgs/os-specific/linux/bpfmon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "bbonev";
> +    repo = "bpfmon";
> +    rev = "v${version}";
> +    sha256 = "sha256-x4EuGZBtg45bD9q1B/6KwjDRXXeRsdFmRllREsech+E=";
> +  };
> +
> +  buildInputs = [ libpcap yascreen ];
> +  makeFlags = [ "DESTDIR=$(out)" ];

see #65718
```suggestion
  makeFlags = [ "PREFIX=$(out)" ];
```
