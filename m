From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: init at 0.1.1
Date: Tue, 23 Jun 2020 02:12:00 +0000
Message-ID: <91323.c647863832@nixpkgs.nixlore.dev>
In-Reply-To: <91323@nixpkgs.nixlore.dev>
References: <91323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91323#issuecomment-647863832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like it will use the headers from the prom directory:

https://github.com/digitalocean/prometheus-client-c/blob/0c15e7e45ad0c3726593591fdd7d8f2fde845fe3/promhttp/CMakeLists.txt#L49

Maybe we should delete it so it has to choose ones from the package – of course the proper solution is [linking against a target obtained by `find_package`](https://pabloariasal.github.io/2018/02/19/its-time-to-do-cmake-right/) but not sure if you are up for that.
