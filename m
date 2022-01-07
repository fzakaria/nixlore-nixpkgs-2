From: "balacij" <balacij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 07 Jan 2022 23:36:56 +0000
Message-ID: <98942.c1007820845@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-1007820845
X-GitHub-Login: balacij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with everything that @nrdxp said. W.r.t. Wayland, I am getting very good and consistent results with everything working perfectly except for `nvidia-settings` (which just completely fails to open). However, to even boot into Wayland, I also had to add:
```
environment.variables = {
...
    MUTTER_ALLOW_HYBRID_GPUS = "1";
...
};
```
or else it would always crash on load, and fallback to X11.

I've found that if you log in to a Wayland Gnome session, and it has `/` and `/boot` mounted, it's likely that it "failed" to load the Wayland session and defaulted to X11 -- I'm not sure why it decides to mount those two, however. By the way, It appears that Gnome on Wayland does not yet support systems with multiple GPUs (including hybrid GPUs fully), however, we can get by just fine if our display is only connected to a single GPU (e.g., our integrated GPUs) through enabling that `MUTTER_ALLOW_HYBRID_GPUS` flag (but, again, we forego `nvidia-settings`).
