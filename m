From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslessaudiochecker: init at 2.0.5
Date: Wed, 27 Oct 2021 21:19:42 +0000
Message-ID: <143227.rc737854931@nixpkgs.nixlore.dev>
In-Reply-To: <143227.patch.de31473c422e@nixpkgs.nixlore.dev>
References: <143227@nixpkgs.nixlore.dev> <143227.patch.de31473c422e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143227#discussion_r737854931
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/losslessaudiochecker/default.nix b/pkgs/applications/audio/losslessaudiochecker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "https://losslessaudiochecker.com/dl/LAC-Linux-64bit.tar.gz";
> +    sha256 = "1i1zbl7sqwxwmhw89lgz922l5k85in3y76zb06h8j3zd0lb20wkq";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  unpackPhase = ''

I'd love to know if there's a better way. It's single file without directories, that has been gzipped and tared for some reason. When unpacking it triggers the error `unpacker appears to have produced no directories`. This was my workaround
