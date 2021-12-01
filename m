From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abricotine
Date: Wed, 01 Dec 2021 15:48:43 +0000
Message-ID: <148152.c983773905@nixpkgs.nixlore.dev>
In-Reply-To: <148152@nixpkgs.nixlore.dev>
References: <148152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148152#issuecomment-983773905
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the permission issue, here are:
- [Line in charge of indicating where to retrieve the config files](https://github.com/brrd/abricotine/blob/d65bf8211540c26f7549fec9d4877e3b482a7007/app/constants.js#L24)
- [Line in charge of the action of copying the config files](https://github.com/brrd/abricotine/blob/d65bf8211540c26f7549fec9d4877e3b482a7007/app/creator.js#L17)

Let me explain what happens:

- As we need to pack it from the asar (as it is an Electron application), it will try to pick the files from `$out/opt/abricotine/resources/app.asar.unpacked/default` and put it at `~/.config/Abricotine`.
- The problem is, when you package something on Nix, you won't be able to write on these files after built neither set them as writable (as it would defeat its purpose), and the code is just copying the content of that directory without verifying if the target is writable in the end. Hence, packaging this on NixOS without a hacky workaround is impossible.
