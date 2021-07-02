From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulse/alsa: No output devices detected since last update
Date: Fri, 02 Jul 2021 00:08:02 +0000
Message-ID: <128925.c872622794@nixpkgs.nixlore.dev>
In-Reply-To: <128925@nixpkgs.nixlore.dev>
References: <128925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128925#issuecomment-872622794
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use plain ALSA and also ran into this issue.

I have two sound cards, so I fixed the problem by setting the default card like this:

```
  sound = {
    enable = true;
    extraConfig = ''
      pcm.!default {
        type hw
        card 1
      }
      
      ctl.!default {
        type hw           
        card 1
      }
    '';
  };
```
