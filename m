From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-user-env-bubblewrap: add compatibility for pipewire alsa emulation
Date: Fri, 16 Jul 2021 12:57:09 +0000
Message-ID: <129846.c881427463@nixpkgs.nixlore.dev>
In-Reply-To: <129846@nixpkgs.nixlore.dev>
References: <129846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129846#issuecomment-881427463
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a way:

```Nix
{
    sound.enable = true;
    services.pipewire.enable = true;
    services.pipewire.alsa.enable = true;
}
```

and then `steam-run speaker-test`.
