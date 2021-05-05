From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 SD card image broken on master
Date: Wed, 05 May 2021 17:47:20 +0000
Message-ID: <111683.c832886122@nixpkgs.nixlore.dev>
In-Reply-To: <111683@nixpkgs.nixlore.dev>
References: <111683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-832886122
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interface/abstraction for `availableKernelModules` is lacking. The fact it's a list, and lists are *really hard* to manipulate once set in NixOS modules makes this basically a hard task. I guess augmenting #78430 with a (default true) `failOnMissingModule` would help. But really what would be required is to tell *per module* whether it is needed, and allow overriding data.

So `availableKernelModules` needs to somehow allow setting "yes/no/optional" per-module, in an ideal world.
