From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: add binaries to PATH for GUI launcher script
Date: Mon, 20 Feb 2023 11:31:20 +0000
Message-ID: <217167.c1436805085@nixpkgs.nixlore.dev>
In-Reply-To: <217167@nixpkgs.nixlore.dev>
References: <217167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217167#issuecomment-1436805085
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An other possibility would be to add coreutils to the PATH in `wrapProgram`
> 
> ```
>     wrapProgram $out/bin/mullvad-vpn \
>       --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
>       --prefix PATH : ${lib.makeBinPath [ coreutils ]}
> ```
> 
> What do you think?

Wasn't aware that was possible. Looks like a better and more elegant solution to me, since we're already using `wrapProgram`.
I'll make the changes soon.
