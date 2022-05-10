From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 10 May 2022 13:25:42 +0000
Message-ID: <140898.c1122391226@nixpkgs.nixlore.dev>
In-Reply-To: <140898@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#issuecomment-1122391226
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

I'll add the webRootOrSlash variable, but more generally about the readability of the PR, I split it into two commits to make the changes clearer:
-The first commit reworks the existing configuration without changing it functionally to prepare for the changes.
-The second one basically only adds the webroot option in the module and modifies the locations accordingly.

I intended for the nextcloud configuration to interfer as little as possible with other bits of nginx configuration. I serve different services on different webroots on my server with no issues.

Lastly, it would indeed be a good thing to add a sanity check for the format of the webroot option, as you noted correctly it only works with a slash at the beginning and no slash at the end.
