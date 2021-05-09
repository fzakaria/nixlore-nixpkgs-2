From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK build broken referring to cairo-xlib under unknown circumstances
Date: Sun, 09 May 2021 02:20:39 +0000
Message-ID: <119841.c835633576@nixpkgs.nixlore.dev>
In-Reply-To: <119841@nixpkgs.nixlore.dev>
References: <119841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119841#issuecomment-835633576
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in a container also. I needed,

    config.environment.noXlibs = false;
rather than,

    # config.environment.noXlibs = pkgs.lib.mkForce false;

which goes into recursion.
