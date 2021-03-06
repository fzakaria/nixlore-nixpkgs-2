From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 06 Mar 2021 21:05:53 +0000
Message-ID: <102547.c792054482@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-792054482
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i talked to @wtay about this in irc the other day and they expressed interest in making `context.objects`, `modules`, etc an array instead of using duplicate keys.

another issue with the nixos module is that there's no way to remove default modules, for instance. in the current config format, setting `context.modules.<name>` to `null` enables that module, the only way to disable is to remove it from the config entirely.

if it was turned into an array, we would be able to generate that config, but we still have the issue of removing defaults. i think in that case if we could optionally override `context.modules` instead of merging it, that would be fine (something like mkOverride)
