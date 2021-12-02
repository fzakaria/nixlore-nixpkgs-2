From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 02 Dec 2021 16:35:13 +0000
Message-ID: <147408.rc761270074@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r761270074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +       void
> +       Transcoder::init()
> +       {
> +      -	ffmpegPath = Service<IConfig>::get()->getPath("ffmpeg-file", "/usr/bin/ffmpeg");
> +      +	ffmpegPath = Service<IConfig>::get()->getPath("ffmpeg-file", "${ffmpeg.bin}/bin/ffmpeg");
> +       	if (!std::filesystem::exists(ffmpegPath))
> +       		throw Exception {"File '" + ffmpegPath.string() + "' does not exist!"};
> +       }

According to https://github.com/epoupon/lms/blob/835e705e09176797ce9f910640ac091c80b5f717/conf/lms.conf#L8 we could do this in the module instead:
```nix
services.lms.settings.ffmpeg-file = "${pkgs.ffmpeg_4.bin}/bin/ffmpeg";
```

Or is the issue that you want to be able to use this software without a configuration file?
