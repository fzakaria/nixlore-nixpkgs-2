From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Wed, 01 Dec 2021 15:20:22 +0000
Message-ID: <101223.c983745849@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-983745849
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it's a loooong due, but it's fixed now :^)

Anyway, the reason it requires `LD_LIBRARY_PATH` is because MS Edge is unable to locate `libudev.so.1` which is provided by `systemd` package, to workaround it I append `${systemd}/lib` to `opt/microsoft/msedge-dev/msedge`'s rpath using `patchelf`.
