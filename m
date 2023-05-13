From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Sat, 13 May 2023 02:02:55 +0000
Message-ID: <229504.rc1192900017@nixpkgs.nixlore.dev>
In-Reply-To: <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev> <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#discussion_r1192900017
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  installPhase = ''
> +      runHook preInstall
> +
> +    install -Dm755 dra-cla $out/bin/dra-cla
> +
> +    wrapProgram $out/bin/dra-cla \
> +      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl mpv aria2 openssl ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl mpv aria2 ffmpeg openssl ]}
```
