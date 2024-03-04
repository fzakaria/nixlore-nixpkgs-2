From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Mon, 04 Mar 2024 15:13:29 +0000
Message-ID: <166909.c1976811694@nixpkgs.nixlore.dev>
In-Reply-To: <166909@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#issuecomment-1976811694
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to necro, but re:
> 
> > [...] requires manual download of the installer from the Wolfram web site. That's because it can not be redistributed.
> 
> Aren't these 2 separate concerns? For the latter, `license = lib.licenses.unfree;` is stopping Hydra from redistributing it, but for the former, the problem to solve is that downloading the installer shell script [from the CDN](https://files.wolframcdn.com/WolframEngine/13.3.0.0/WolframEngine_13.3.0_LINUX.sh) doesn't work without a token. (It's not a question of licensing, since you don't need to authenticate to get a token; the download page explicitly says the _next_ step is provisioning a license.)
> 
> I was wondering if it's possible to use the [official Docker image](https://hub.docker.com/r/wolframresearch/wolframengine) as the source for this derivation, at least when `lang == "en"`. After some time, I came up with an expression for fetching the relevant layer from Docker Hub, and with some wrangling the file tree is nearly identical to the one resulting from running the install script (`Unix/Installer/MathInstaller` in the self-extracting archive).
> Nix expressions
> diff

Please see https://www.wolfram.com/engine/faq/
