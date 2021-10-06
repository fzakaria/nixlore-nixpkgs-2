From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: Improve socket handling
Date: Wed, 06 Oct 2021 10:06:02 +0000
Message-ID: <140668.c935893677@nixpkgs.nixlore.dev>
In-Reply-To: <140668@nixpkgs.nixlore.dev>
References: <140668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140668#issuecomment-935893677
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I'm assuming you mean that you expected the socket to stay untouched since stopping the service when it changed makes sense to me.

Yes, that would be great and it also was my initial implementation. This does lead to a race, however. Say we have a socket-activated unit and something that takes ages to stop, like Confluence. We stop the service and Confluence and the service immediately stops while Confluence runs into the 1m30s limit. That gives the socket 1m30s to activate the **old** service because we haven't reloaded systemd at this point since this is done after all services that are to be stopped are stopped.

To make matters a bit less bad, I'm stopping the socket and then restart it as opposed to starting it since that is a couple of seconds earlier.
