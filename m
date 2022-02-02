From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alsamixer broken in nixos-unstable
Date: Wed, 02 Feb 2022 20:48:23 +0000
Message-ID: <157442.c1028344590@nixpkgs.nixlore.dev>
In-Reply-To: <157442@nixpkgs.nixlore.dev>
References: <157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157442#issuecomment-1028344590
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this doesn't go for the root issue, which @dtzWill addresses above, if you're using PipeWire there's a simple solution which is to disable Alsa altogether. If all you want is to hear your laptop's soundspeakers and control your audio again, which in my case is done with amixer, the following configuration should work fine:

    services.pipewire = {
        enable = true;
        alsa = {
            enable = false;
        };
    };
