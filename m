From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Wed, 23 Oct 2024 05:00:26 +0000
Message-ID: <208181.rc1811845658@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810640754@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810640754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1811845658
X-GitHub-Login: numinit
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

Technically a username (without a password) is valid. I'm interpreting a password without a username as a sort of API key usecase, though this is more for URIs in general even though not necessarily Postgres ones.
