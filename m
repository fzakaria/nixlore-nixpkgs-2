From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 18:44:57 +0000
Message-ID: <109561.c766410913@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-766410913
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up setting settings.client_api.registration_disabled to default true, which means you *won't* be able to log into your own server by default without either `services.matrix-dendrite.settings.client_api.registration_disabled = true;` or `services.matrix-dendrite.settings.client_api.registration_shared_secret = "mysecretpassword";`

This is more secure, maybe a bit annoying though. I also don't like that it's store-readable, so I didn't make it an option.
