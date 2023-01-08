From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 17:30:57 +0000
Message-ID: <208964.c1374887200@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374887200
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I did
> 
> ```nix
> ESBUILD_BINARY_PATH = "${lib.getExe esbuild}";
> ```
> 
>  
> , the build is failing because Node.js wants a different version of esbuild. You can't specify an earlier version, right?

You can, see [here](https://github.com/NixOS/nixpkgs/blob/186a0b45757c69e2408c6ed239e517695ec6a303/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix#L37).

> Okay, so I upgraded dependencies so that the esbuild is compatible with the one in nixpkgs but now it fails because svelte wants vite v3.2.0 but I specified v4.0.4. v4.0.4 works though with `npm install --force`. v4.0.4 has the newer esbuild version. I set `--force` in the `npmFlags` but it still doesn't work…

Got reproducible steps for this scenario? I presume it's a difference between `npm install` and `npm ci`.
