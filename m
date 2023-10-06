From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing fails to delete old folders
Date: Fri, 06 Oct 2023 09:52:42 +0000
Message-ID: <259256.c1750313126@nixpkgs.nixlore.dev>
In-Reply-To: <259256@nixpkgs.nixlore.dev>
References: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256#issuecomment-1750313126
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I usually do something like
> 
> ```
> settings.folders."/home/lass/sync".devices = [ "laptop" "desktop" ];
> ```

Could you perhaps give more context? I don't understand what kind of a json object is passed to the `jq` commands when you do that. I also observed in the below code that "/" are taken care of in a special way?

https://github.com/NixOS/nixpkgs/blob/34585a2b76ea47c98cf23217a0afba607aca4ed6/nixos/modules/services/networking/syncthing.nix#L328-L342

> Were there any problems with PUTing the config if we want to override folders and devices anyway?

As I in #259259, I don't like how the code diverges in the `if else`, and it seems to me it doesn't handle the case where you want to delete a stale folder, and you don't `overrideDevices`.
