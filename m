From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Thu, 23 Sep 2021 10:55:18 +0000
Message-ID: <129567.c925704968@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-925704968
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iclanzan AFAIK pipewire still relies on all the dependency modules being listed first in the config file so the roc module should be listed near the end, definitely after `libpipewire-module-protocol-native`.

Also if you only add the roc module to your nixos config it won't work as that replaces the entire array from the config file. You'll have to check the modules that are loaded in the default config from the pipewire module or from upstream git and replicate them in the same order in your nixos configuration if that is the case.

I think there was some talk about letting modules request their dependencies to be loaded on demand but I don't know how far that plan went.
