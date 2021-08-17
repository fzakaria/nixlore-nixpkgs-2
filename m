From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 17 Aug 2021 10:53:52 +0000
Message-ID: <118093.rc690257300@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672361667@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672361667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r690257300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis.nix b/nixos/tests/nextcloud/with-declarative-redis.nix
> @@ -0,0 +1,103 @@
> [...]
> +    nextcloud.succeed(
> +        "${withRcloneEnv} ${copySharedFile}"
> +    )
> +    client.wait_for_unit("multi-user.target")
> +    client.succeed(
> +        "${withRcloneEnv} ${diffSharedFile}"
> +    )
> +  '';

Perhaps try to upload a file to nextcloud with `rclone` (the `basic.nix` shows how to do that) and then check if something was written to the cache (no idea if that works, but such a test IMHO makes sense to check for potential regression in the cache config in the future).
