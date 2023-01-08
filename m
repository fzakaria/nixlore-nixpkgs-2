From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving user supplied PipeWire config to a separate file.
Date: Sun, 08 Jan 2023 13:49:24 +0000
Message-ID: <205289.c1374841041@nixpkgs.nixlore.dev>
In-Reply-To: <205289@nixpkgs.nixlore.dev>
References: <205289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205289#issuecomment-1374841041
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Lists of submodules_ are definitely something to avoid, because they allow no customization. (Also lists of anything in general, but the more complicated the list item is, the more likely it is you'll want to override it.)

In this case it seems that the list is part of a mapped format. Perhaps we could add an option outside `services.pipewire.config` to generate a module list. That's what I did for [metricbeat modules](https://search.nixos.org/options?channel=unstable&show=services.metricbeat.modules&from=0&size=50&sort=relevance&type=packages&query=metricbeat). Maybe add an `enable = mkOption { default = true }` option if you need users to be able to disable system-provided default modules.
