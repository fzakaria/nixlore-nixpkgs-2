From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Tue, 22 Oct 2024 12:33:59 +0000
Message-ID: <208181.rc1810640754@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.647517783b32@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.647517783b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1810640754
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -1,32 +1,87 @@
> [...]
> +
> +    userPart =
> +      if user == null && password == null then
> +        ""
> +      else if user != null && password != null then
> +        escapeURL user + ":" + escapeURL password
> +      else
> +        escapeURL (if password != null then password else user);

I'm not sure this is correct. This logic could produce `password@host`, but that would be interpreted as a username. Is it  even valid to have a password and no username?
