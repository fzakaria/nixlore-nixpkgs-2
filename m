From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sat, 23 Jan 2021 00:06:06 +0000
Message-ID: <110473.c765792820@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765792820
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems you have to manually add xauth into the container (I think toolbox was supposed to handle this for you):

1. On host:  copy the result of xauth list | grep `uname -n`
2. In container: copy the key into xauth add $DISPLAY . hexname
3. In container: firefox
