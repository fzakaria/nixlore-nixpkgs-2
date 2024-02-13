From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Tue, 13 Feb 2024 17:36:07 +0000
Message-ID: <245155.c1942074078@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1942074078
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using notify_push on the same machine and connect to postgres via unix socket 😅

Why are the options copied from Nextcloud then if it's not possible to use it on a remote machine (at least that's my assumption based on what I've written above). Then it should be made sure with an assertion that both services do run on the same machine.

Anyways, nto sure if reusing the secret file here is sensible: it's designed to contain any kind secret for Nextcloud and those shouldn't be made available to other services like notify_push unless necessary (otherwise we could just store all our credentials in the store and skip the secret file pattern entirely).
