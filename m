From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quich: init at 3.1.0
Date: Fri, 02 Apr 2021 12:42:43 +0000
Message-ID: <118286.rc606219461@nixpkgs.nixlore.dev>
In-Reply-To: <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
References: <118286@nixpkgs.nixlore.dev> <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118286#discussion_r606219461
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/quich/default.nix b/pkgs/tools/misc/quich/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1n9c01q2v6g9wnmxp248yclhp8cxclnj0yyn1qrvjsn6srcpr22c";
> +  };
> +
> +  doCheck = true;
> +
> +  makeFlags = [ "DESTDIR=" "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "DESTDIR=" "PREFIX=$(out)"  "CC=${stdenv.cc.targetPrefix}cc"  ];
```

Fixes build for me, macos 10.14
