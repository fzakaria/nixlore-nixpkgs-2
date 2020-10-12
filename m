From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: 20.03: After upgrade to 11.8: html/template: "home" is undefined
Date: Mon, 12 Oct 2020 20:19:27 +0000
Message-ID: <100343.c707325971@nixpkgs.nixlore.dev>
In-Reply-To: <100343@nixpkgs.nixlore.dev>
References: <100343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100343#issuecomment-707325971
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is caused by overwriting `systemd.services.gitea.serviceConfig`. This causes that `app.ini` is not reconstructed and so the wrong `STATIC_ROOT_PATH` is set.
