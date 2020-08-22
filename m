From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix libXScrnSaver dynamic dependency
Date: Sat, 22 Aug 2020 02:47:56 +0000
Message-ID: <95896.c678583452@nixpkgs.nixlore.dev>
In-Reply-To: <95896@nixpkgs.nixlore.dev>
References: <95896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95896#issuecomment-678583452
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested both `firefox` and `firefox-unwrapped` by checking that they loaded `libXss` after playing a video with:

    MOZ_LOG=LinuxWakeLog:5 ./result/bin/firefox
    lsof -p <pid> | grep libXss

Using the `MOZ_LOG` tells Firefox to log when it tries to disable DPMS (should be when you play a video) which also includes the main thread PID.
