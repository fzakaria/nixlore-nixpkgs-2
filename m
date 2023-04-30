From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/versions: dateFormat init
Date: Sun, 30 Apr 2023 09:25:41 +0000
Message-ID: <228802.rc1181197304@nixpkgs.nixlore.dev>
In-Reply-To: <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
References: <228802@nixpkgs.nixlore.dev> <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228802#discussion_r1181197304
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -61,4 +61,17 @@ rec {
> [...]
> +       dateFormat "19700101"
> +       => "1970-01-01"
> +       dateFormat self.lastModifiedDate # (20230426163528)
> +       => "2023-04-26"
> +  */
> +  dateFormat = d:
> +    assert lib.assertMsg ((builtins.stringLength d) >= 8) "versions.dateFormat: date string length must be at least 8 characters long!";
> +    builtins.concatStringsSep "-" (builtins.match "(.{4})(.{2})(.{2}).*" d);

The `.*` part is untested.
