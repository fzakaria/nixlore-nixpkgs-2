From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost: Refactoring and upgrades
Date: Fri, 01 Jul 2022 19:52:31 +0000
Message-ID: <178389.rc912219846@nixpkgs.nixlore.dev>
In-Reply-To: <178389.patch.627579b71a42@nixpkgs.nixlore.dev>
References: <178389@nixpkgs.nixlore.dev> <178389.patch.627579b71a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178389#discussion_r912219846
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -1,101 +1,51 @@
> [...]
> -      find $out -type f -exec chmod -x {} \;
> -    '';
> +  meta = with lib; {
> +    description = "Mattermost is an open source platform for secure collaboration across the entire software development lifecycle";
> +    homepage = "https://www.mattermost.org";
> +    license = with licenses; [ agpl3 asl20 ];
> +    maintainers = with maintainers; [ fpletz ryantm numinit kranzes ];
> +    platforms = [ "x86_64-linux" ];

Why is this restriction necessary? The go code should work on every platform we support and the webapp should be architecture-agnostic, right?
