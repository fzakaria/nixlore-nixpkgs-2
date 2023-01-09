From: "mikkel1156" <mikkel1156@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Mon, 09 Jan 2023 17:56:52 +0000
Message-ID: <203976.c1376027352@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1376027352
X-GitHub-Login: mikkel1156
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My logs pointed to the issue being that OpenSSL is looking for the certificates in OpenSSL inside the nix-store (which doesn't exist of course) instead of the OS one. Turning off certificate verification for my connection was a simpler solution for me.
