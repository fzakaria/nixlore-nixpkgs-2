From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Wed, 27 Dec 2023 09:33:22 +0000
Message-ID: <213263.c1870120758@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1870120758
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost packaged up a new version of the driver same as @AndrewKvalheim before I realized there's duplication. 

Few notes for unification however:
* It should not be necessary to require running as root. I managed to get this working using proper udev rules that grant permissions to the device to currently logged in user
* `/var/lib` files are only read as far as I can tell. They belong in `/usr/share` (or just keep it under /opt/ with the rest)
* Desktop file should be packaged so that it can be run without going into console
