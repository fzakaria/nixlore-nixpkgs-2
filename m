From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 22:37:31 +0000
Message-ID: <178202.c1159822933@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202#issuecomment-1159822933
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps we could add a feature to merge multiple password files into one to pass to ext_password_backend.
> 
> It's shouldn't be too hard to write a patch for this: the code is strangely simple. It's just a matter of extending the `ext_password_file_data->path` to an array and iterating over the paths when looking for the password.

I meant implementing the merge in the NixOS module. Implementing it in wpa_supplicant is a bit more complicated, because I don't think the config format natively supports lists. The existing lists are all ad-hoc using some separator. Multiple files could be passed to the file backend separated with `|` like the test backend, but I think it would be more elegant (but more complicated) to support multiple backend instances.

For now, I'm just using `ext_password_backend` and implementing the merge in my config, see: https://github.com/lopsided98/nixos-config/blob/master/modules/local/networking/wireless/default.nix. 

#178282 is required to enable the file backend.
