From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: update support for different audio backends
Date: Thu, 02 Dec 2021 16:19:52 +0000
Message-ID: <148287.rc761255843@nixpkgs.nixlore.dev>
In-Reply-To: <148287.patch.0f2403662bd7@nixpkgs.nixlore.dev>
References: <148287@nixpkgs.nixlore.dev> <148287.patch.0f2403662bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148287#discussion_r761255843
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25213,6 +25213,14 @@ with pkgs;
> [...]
> +  gqrx-portaudio = callPackage ../applications/radio/gqrx {
> +    portaudioSupport = true;
> +    pulseaudioSupport = false;
> +  };
> +  gqrx-gr-audio = callPackage ../applications/radio/gqrx {
> +    portaudioSupport = false;
> +    pulseaudioSupport = false;
> +  };

Newbie here, why does gqrx-gr-audio not need any audio support? Is it simply unused functionality under GnuRadio? Does it cause hanging when using pipewire?
