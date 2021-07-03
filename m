From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Sat, 03 Jul 2021 18:02:25 +0000
Message-ID: <128540.c873446373@nixpkgs.nixlore.dev>
In-Reply-To: <128540@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#issuecomment-873446373
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into it a bit more, comments in `bluez-monitor.conf`mention that those are only the defaults and has rules for overriding them so changing the db directly is not needed and we don't even really need to expose it in the module config. As it currently is (simply replacing the whole db), the hardware db option looks a lot like a footgun so I'd say remove it entirely. Arguably the file doesn't even need to make the trip through the JSON conversion, but let's stick to the existing processes and keep it around for now, just without the option for changing it.
