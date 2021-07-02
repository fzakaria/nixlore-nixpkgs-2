From: "mmequignon" <mmequignon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulse/alsa: No output devices detected since last update
Date: Fri, 02 Jul 2021 15:55:46 +0000
Message-ID: <128925.c873098501@nixpkgs.nixlore.dev>
In-Reply-To: <128925@nixpkgs.nixlore.dev>
References: <128925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128925#issuecomment-873098501
X-GitHub-Login: mmequignon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use plain ALSA and also ran into this issue.
> 
> I have two sound cards, so I fixed the problem by setting the default card like this:
> 
> ```
>   sound = {
>     enable = true;
>     extraConfig = ''
>       pcm.!default {
>         type hw
>         card 1
>       }
>       
>       ctl.!default {
>         type hw           
>         card 1
>       }
>     '';
>   };
> ```

It does not work for me as I'm using pulse, and the two of my cards, but I'm sure it works otherwise, thanks! :smile:
