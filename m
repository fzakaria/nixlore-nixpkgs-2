From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Tue, 22 Mar 2022 11:16:56 +0000
Message-ID: <165231.c1075043587@nixpkgs.nixlore.dev>
In-Reply-To: <165231@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#issuecomment-1075043587
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a new commit that adds a new option, `pipewire.audio.enable`, that should be used as a global control for whether PW is allowed to do audio things. It conflicts with Pulse inherently, because only one of the two can grab audio devices, but not with JACK, as PW-on-JACK-on-ALSA is a somewhat supported use case.
