From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Wed, 23 Oct 2024 14:41:10 +0000
Message-ID: <208181.rc1812934441@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810640754@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810640754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1812934441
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

In a URL with `apikey@host`, `apikey` is parsed as a username, even if its function is closer to a password. If someone wants to connect to their postgres with an API key, they probably know enough about URLs to know they should use the username field.
