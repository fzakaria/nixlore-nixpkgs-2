From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Tue, 21 Jun 2022 19:23:54 +0000
Message-ID: <176303.c1162228964@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1162228964
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I left the DISTRIBUTION constants as is so that the package would still find plugins/scripts installed in those paths. I thought that might be useful on a non-NixOS system or if someone wanted to install additional plugins/scripts using a NixOS module

I understand, but for additional systemwide and per-user plugins/scripts other locations are used by pop-launcher  
https://github.com/pop-os/launcher#plugin-directories

For non-NixOS systems, this *may* help, but again, there are other locations were additions plugins/scripts are supposed to be placed. For additional NixOS modules providing plugins/scripts `/usr/lib` does not help either, because on nix systems there is no `/usr/lib`.

On that note, maybe you also want to consider, changing the plugin/script path from `share` to `lib`.  
Here is one example where this is done:  
https://github.com/NixOS/nixpkgs/blob/0d68d7c857fe301d49cdcd56130e0beea4ecd5aa/pkgs/applications/misc/onboard/default.nix#L143

These are just my two cents, I dont have any say in here
