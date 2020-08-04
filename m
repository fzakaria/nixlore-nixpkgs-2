From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Tue, 04 Aug 2020 22:44:41 +0000
Message-ID: <93725.c668861145@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-668861145
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I use `services.pipewire.enable = true;` without enabling `services.pipewire.alsa.enable = true;` I get:
> 
> ```
> error: The option `nodes.desktop.configuration.environment.etc.alsa/conf.d/50-pipewire.conf.source' is used but not defined.
> (use '--show-trace' to show detailed location information)
> ```

Thanks for noticing. I accidentally made a modification in refactoring which broke this without noticing. For files, `mkIf` needs to be placed on the attribute set and not on the source. I just pushed a fix.
