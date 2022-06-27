From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Mon, 27 Jun 2022 23:38:29 +0000
Message-ID: <179088.c1168038603@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1168038603
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Couldn't fetch latest release Get "https://api.github.com/repos/noisetorch/NoiseTorch/releases/latest": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
> ```
> 
> Can we disable the update mechanism? We couldn't use it either way.

i have briefly looked at the upstream project.
at some  point they seem to have a check if the update url is not set https://github.com/noisetorch/NoiseTorch/blob/0f1765c1e8bd5164fe895ae4aa13e3385740d0c0/Makefile#L1 && https://github.com/noisetorch/NoiseTorch/blob/0f1765c1e8bd5164fe895ae4aa13e3385740d0c0/update.go#L83

but on the other hand its hard coded.

https://github.com/noisetorch/NoiseTorch/blob/0f1765c1e8bd5164fe895ae4aa13e3385740d0c0/update.go#L162

some how looks like a bug for me (as mixing does not make so much sense and hard coding isnt a good idea).

someone could raise an issue upstream and kindly ask if they can add a way to disable automated updates, as its not very package manager friendly (even when not looking at nixpkgs).

but doing things there, may be a bit over the goal of a patch version bump.

btw: the version check seems to work fine where i am, maybe it was a temporary issue that it failed?
