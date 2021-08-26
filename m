From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Thu, 26 Aug 2021 08:05:32 +0000
Message-ID: <135313.c906187382@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-906187382
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like those errors are due to Keycloak being shutdown before it's finished initializing. I'm able to trigger it by stopping the service right after starting it. This is what's happening in your log too, but it doesn't really say _why_ `keycloak.service` was stopped. It doesn't seem to be happening spontaneously for me, either on my production server or test server. And yeah, it seems harmless, so it's probably not something to worry about, but it is curious..
