From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux: init at 0.15.0
Date: Fri, 23 Sep 2022 15:38:51 +0000
Message-ID: <192616.rc978814057@nixpkgs.nixlore.dev>
In-Reply-To: <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
References: <192616@nixpkgs.nixlore.dev> <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192616#discussion_r978814057
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/lux/default.nix b/pkgs/tools/video/lux/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ ffmpeg ];
> +
> +  vendorSha256 = "sha256-SHUtyfGRGriEaESo6th7gGQn6V4REdk3XT0ZlGwky7E=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  doCheck = false;
> +

```suggestion

  postInstall = ''
    wrapProgram $out/bin/lux \
      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
  '';

```
