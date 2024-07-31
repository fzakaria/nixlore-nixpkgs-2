From: "StealthyKamereon" <StealthyKamereon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Wed, 31 Jul 2024 18:11:59 +0000
Message-ID: <206378.c2261113685@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2261113685
X-GitHub-Login: StealthyKamereon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind I found how to solve the original bug. I got inspired by https://gist.github.com/danbst/a335b93f515606975bc1e6425ce9fecb and found that I was missing `libpulseaudio`.
I then enabled `nix-ld` with :
```nix
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    ...
    libpulseaudio
  ];
```
You may also need `libGL` and `glfw` (I do but I don't want to clutter the paste for those who are interested only in the bug).
