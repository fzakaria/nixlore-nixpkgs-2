From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving user supplied PipeWire config to a separate file.
Date: Fri, 09 Dec 2022 12:46:43 +0000
Message-ID: <205289.c1344268692@nixpkgs.nixlore.dev>
In-Reply-To: <205289@nixpkgs.nixlore.dev>
References: <205289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205289#issuecomment-1344268692
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the problem isn't that the modules you specify are placed at the top of the list (while that would indeed also be a problem) but rather that the list you provide **completely replaces** the default list which includes among other things the pipewire core protocol module that *everything* else depends on. The workaround for this is to add all modules that are listed in the default config to your configuration.nix.

The reason why it works like this is a limitation in Nix: when merging attrsets, any lists will get replaced rather than joined. But even if that wasn't the case we'd want to have a way of removing things from the default config.

I guess one way around it would be to introduce something like an `additionalDaemonModules` config option that specifies a list of modules to be appended to `services.pipewire.config.pipewire."context.modules"`. Personally I would not mind restructuring the pipewire module since the current state of it is very much a least effort conversion from the SPA- JSON config files.
