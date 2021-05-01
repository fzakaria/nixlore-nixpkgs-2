From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Sat, 01 May 2021 05:12:50 +0000
Message-ID: <121226.c830540840@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830540840
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

> @zhaofengli It seems to start when I also add
> 
> ```
> services.gnome3.core-os-services.enable = true;
> ```

Hmm, good catch. I don't have it enabled, but I have `programs.dconf.enable` and disabling it plus deleting the configurations in `~/.config` and `~/.local/share` was enough for me to reproduce the crash. Let's play safe so I've added `core-os-services` to the module.
