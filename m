From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Thu, 18 May 2023 18:02:47 +0000
Message-ID: <232467.c1553424548@nixpkgs.nixlore.dev>
In-Reply-To: <232467@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#issuecomment-1553424548
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the configuration by downloading both trutype and opentype.
But two problems arise:
- `fc-cache` can't seem to find the opentype font, I did a `fc-cache -f -v && fc-list | grep opentype | grep intel` and nothing was found 
- I don't like that the `unpackPhase` unpacks the contents of `$srcs` two times. It seems that it launches the unpack phase function for all the values contained in the variable `$srcs` hence two times. I would like to do everything in one go (less noise and machine utilization)
